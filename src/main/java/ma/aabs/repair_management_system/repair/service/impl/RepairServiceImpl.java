package ma.aabs.repair_management_system.repair.service.impl;

import jakarta.transaction.Transactional;
import lombok.RequiredArgsConstructor;
import ma.aabs.repair_management_system.repair.dao.entities.DeviceNote;
import ma.aabs.repair_management_system.repair.dao.entities.Repair;
import ma.aabs.repair_management_system.repair.dao.entities.RepairDevice;
import ma.aabs.repair_management_system.repair.dao.mockentities.Client;
import ma.aabs.repair_management_system.repair.dao.repo.ClientRepo;
import ma.aabs.repair_management_system.repair.dao.repo.DeviceNoteRepo;
import ma.aabs.repair_management_system.repair.dao.repo.RepairDeviceRepo;
import ma.aabs.repair_management_system.repair.dao.repo.RepairRepo;
import ma.aabs.repair_management_system.repair.dao.repo.RepairmanRepo;
import ma.aabs.repair_management_system.repair.exception.ResourceNotFoundException;
import ma.aabs.repair_management_system.repair.dao.specs.RepairSpecs;
import ma.aabs.repair_management_system.repair.service.dto.DeviceNoteDTO;
import ma.aabs.repair_management_system.repair.service.dto.RepairDTO;
import ma.aabs.repair_management_system.repair.service.facade.FactureService;
import ma.aabs.repair_management_system.repair.service.facade.RepairService;
import ma.aabs.repair_management_system.repair.service.mapper.DeviceNoteMapper;
import ma.aabs.repair_management_system.repair.service.mapper.RepairMapper;
import ma.aabs.repair_management_system.repair.util.Utils;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
@RequiredArgsConstructor
public class RepairServiceImpl implements RepairService {

    private final RepairRepo repo;
    private final FactureService factureService;
    private final ClientRepo clientRepo;
    private final RepairmanRepo repairmanRepo;
    private final RepairDeviceRepo deviceRepo;
    private final DeviceNoteRepo noteRepo;
    private final RepairMapper mapper;
    private final DeviceNoteMapper noteMapper;

    @Override
    @Transactional
    public RepairDTO create(RepairDTO dto) {
        Repair repair = mapper.toEntity(dto);
        
        // Handle Client
        if (dto.getClientId() != null && !dto.getClientId().isEmpty()) {
            repair.setClient(clientRepo.findById(dto.getClientId()).orElse(null));
        } else if (dto.getNewClient() != null) {
            Client newClient = Client.builder()
                    .name(dto.getNewClient().getName())
                    .phoneNumber(dto.getNewClient().getPhoneNumber())
                    .address(dto.getNewClient().getAddress())
                    .build();
            repair.setClient(clientRepo.save(newClient));
        }

        // Handle Repairman (Assign first available or mock)
        repair.setRepairman(repairmanRepo.findAll().stream().findFirst().orElse(null));
        
        repair.setTrackingCode(Utils.generateTrackingCode());
        repair.getRepairDevices().forEach(e -> e.setRepair(repair));
        
        var savedRepair = repo.save(repair);
        
        // Generate Facture
        factureService.createOrUpdateForRepair(savedRepair);
        
        return mapper.toDTO(savedRepair);
    }

    @Override
    @Transactional
    public RepairDTO update(String id, RepairDTO dto) {
        var foundRepair = repo.findById(id).orElseThrow(() -> new ResourceNotFoundException("Repair not found"));
        
        // Update basic fields
        foundRepair.setStatusGlobal(dto.getStatusGlobal());
        
        // Update Client
        if (dto.getClientId() != null && !dto.getClientId().isEmpty()) {
            foundRepair.setClient(clientRepo.findById(dto.getClientId()).orElse(null));
        } else if (dto.getNewClient() != null && dto.getNewClient().getName() != null && !dto.getNewClient().getName().isEmpty()) {
            Client newClient = Client.builder()
                    .name(dto.getNewClient().getName())
                    .phoneNumber(dto.getNewClient().getPhoneNumber())
                    .address(dto.getNewClient().getAddress())
                    .build();
            foundRepair.setClient(clientRepo.save(newClient));
        }
        
        // Update Devices (Simple replacement for now, or could be more complex)
        foundRepair.getRepairDevices().clear();
        if (dto.getRepairDevices() != null) {
            dto.getRepairDevices().forEach(d -> {
                RepairDevice rd = RepairDevice.builder()
                        .deviceName(d.getDeviceName())
                        .imei(d.getImei())
                        .issue(d.getIssue())
                        .price(d.getPrice())
                        .status(d.getStatus())
                        .repair(foundRepair)
                        .build();
                foundRepair.getRepairDevices().add(rd);
            });
        }

        var savedRepair = repo.save(foundRepair);

        // Update Facture
        factureService.createOrUpdateForRepair(savedRepair);
        
        return mapper.toDTO(savedRepair);
    }

    @Override
    @Transactional
    public void delete(String id) {
        repo.deleteById(id);
    }

    @Override
    public RepairDTO findById(String id) {
        return repo.findById(id).map(mapper::toDTO)
                .orElseThrow(() -> new ResourceNotFoundException("Repair with ID " + id + " doesn't exists."));
    }

    @Override
    public RepairDTO findByTrackingCode(String trackingCode) {
        return repo.findByTrackingCode(trackingCode).map(mapper::toDTO)
                .orElseThrow(() -> new ResourceNotFoundException("Repair with tracking code " + trackingCode + " doesn't exists."));
    }

    @Override
    public RepairDTO findByClientInput(String input) {
        return repo.findByTrackingCode(input)
                .or(() -> repo.findTopByClient_PhoneNumberOrderByCreatedAtDesc(input))
                .or(() -> repo.findFirstByRepairDevices_ImeiOrderByCreatedAtDesc(input))
                .map(mapper::toDTO)
                .orElseThrow(() -> new ResourceNotFoundException("No repair found for: " + input));
    }

    @Override
    public List<RepairDTO> findAll() {
        return repo.findAll().stream().map(mapper::toDTO).toList();
    }

    @Override
    public Page<RepairDTO> search(String query, Integer status, Pageable pageable) {
        Specification<Repair> spec = Specification.where(RepairSpecs.hasStatus(status))
                .and(RepairSpecs.matchesQuery(query));
        return repo.findAll(spec, pageable).map(mapper::toDTO);
    }

    @Override
    @Transactional
    public void updateDeviceStatus(String deviceId, int status) {
        RepairDevice device = deviceRepo.findById(deviceId)
                .orElseThrow(() -> new ResourceNotFoundException("Device not found"));
        device.setStatus(status);
        deviceRepo.save(device);
        
        // Optionally update global status of the repair
        updateGlobalStatus(device.getRepair());
    }

    @Override
    @Transactional
    public void updateRepairStatus(String repairId, int status) {
        Repair repair = repo.findById(repairId)
                .orElseThrow(() -> new ResourceNotFoundException("Repair not found"));
        repair.setStatusGlobal(status);
        repo.save(repair);
    }

    @Override
    @Transactional
    public DeviceNoteDTO addDeviceNote(String deviceId, String content) {
        RepairDevice device = deviceRepo.findById(deviceId)
                .orElseThrow(() -> new ResourceNotFoundException("Device not found"));
        DeviceNote note = DeviceNote.builder()
                .repairDevice(device)
                .content(content)
                .build();
        return noteMapper.toDTO(noteRepo.save(note));
    }

    private void updateGlobalStatus(Repair repair) {
        List<RepairDevice> devices = repair.getRepairDevices();
        if (devices.isEmpty()) return;

        boolean allFixed = devices.stream().allMatch(d -> d.getStatus() == 2 || d.getStatus() == 3);
        if (allFixed) {
            repair.setStatusGlobal(1); // Completed
        } else {
            repair.setStatusGlobal(0); // Pending/In Progress
        }
        repo.save(repair);
    }
}
