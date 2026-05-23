package ma.aabs.repair_management_system.repair.service.impl;

import jakarta.transaction.Transactional;
import lombok.RequiredArgsConstructor;
import ma.aabs.repair_management_system.owner.dao.entities.Owner;
import ma.aabs.repair_management_system.owner.service.impl.StoreContextService;
import ma.aabs.repair_management_system.repairer.dao.entities.Repairer;
import ma.aabs.repair_management_system.owner.dao.entities.Store;
import ma.aabs.repair_management_system.auth.dao.entities.User;
import ma.aabs.repair_management_system.auth.dao.entities.UserRole;
import ma.aabs.repair_management_system.repairer.dao.repo.RepairerRepository;
import ma.aabs.repair_management_system.owner.dao.repo.StoreRepository;
import ma.aabs.repair_management_system.auth.service.impl.AuthService;
import ma.aabs.repair_management_system.repair.dao.entities.DeviceNote;
import ma.aabs.repair_management_system.repair.dao.entities.Repair;
import ma.aabs.repair_management_system.repair.dao.entities.RepairDevice;
import ma.aabs.repair_management_system.repair.dao.entities.Client;
import ma.aabs.repair_management_system.repair.dao.repo.ClientRepo;
import ma.aabs.repair_management_system.repair.dao.repo.DeviceNoteRepo;
import ma.aabs.repair_management_system.repair.dao.repo.RepairDeviceRepo;
import ma.aabs.repair_management_system.repair.dao.repo.RepairRepo;
import ma.aabs.repair_management_system.repair.exception.ResourceNotFoundException;
import ma.aabs.repair_management_system.repair.dao.specs.RepairSpecs;
import ma.aabs.repair_management_system.repair.service.dto.DeviceNoteDTO;
import ma.aabs.repair_management_system.repair.service.dto.RepairDTO;
import ma.aabs.repair_management_system.repair.service.facade.FactureService;
import ma.aabs.repair_management_system.repair.service.facade.PaymentService;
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
    private final PaymentService paymentService;
    private final ClientRepo clientRepo;
    private final StoreRepository storeRepository;
    private final RepairerRepository repairerRepository;
    private final RepairDeviceRepo deviceRepo;
    private final DeviceNoteRepo noteRepo;
    private final RepairMapper mapper;
    private final DeviceNoteMapper noteMapper;
    private final AuthService authService;
    private final StoreContextService storeContextService;
    private final ma.aabs.repair_management_system.auth.service.impl.FileStorageService fileStorageService;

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
            
            if (dto.getNewClient().getProfileImageFile() != null && !dto.getNewClient().getProfileImageFile().isEmpty()) {
                newClient.setProfileImage(fileStorageService.storeProfileImage(dto.getNewClient().getProfileImageFile()));
            }
            
            repair.setClient(clientRepo.save(newClient));
        }

        assignStoreAndRepairer(repair, dto);
        
        repair.setTrackingCode(Utils.generateTrackingCode());
        repair.getRepairDevices().forEach(e -> e.setRepair(repair));
        
        var savedRepair = repo.save(repair);
        return mapper.toDTO(savedRepair);
    }

    @Override
    @Transactional
    public RepairDTO update(String id, RepairDTO dto) {
        var foundRepair = repo.findById(id).orElseThrow(() -> new ResourceNotFoundException("Repair not found"));
        
        // Update basic fields
        foundRepair.setStatusGlobal(dto.getStatusGlobal());
        assignStoreAndRepairer(foundRepair, dto);
        
        // Update Client
        if (dto.getClientId() != null && !dto.getClientId().isEmpty()) {
            foundRepair.setClient(clientRepo.findById(dto.getClientId()).orElse(null));
        } else if (dto.getNewClient() != null && dto.getNewClient().getName() != null && !dto.getNewClient().getName().isEmpty()) {
            Client newClient = Client.builder()
                    .name(dto.getNewClient().getName())
                    .phoneNumber(dto.getNewClient().getPhoneNumber())
                    .address(dto.getNewClient().getAddress())
                    .build();
            
            if (dto.getNewClient().getProfileImageFile() != null && !dto.getNewClient().getProfileImageFile().isEmpty()) {
                newClient.setProfileImage(fileStorageService.storeProfileImage(dto.getNewClient().getProfileImageFile()));
            }
            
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
    public Page<RepairDTO> search(String query, Integer status, Long storeId, Long repairerId, Pageable pageable) {
        Long effectiveStoreId = storeId != null ? storeId : storeContextService.getCurrentStoreId();
        Specification<Repair> spec = Specification.where(RepairSpecs.hasStatus(status))
                .and(RepairSpecs.matchesQuery(query))
                .and(RepairSpecs.hasStore(effectiveStoreId))
                .and(RepairSpecs.hasRepairer(repairerId))
                .and(currentUserScope());
        return repo.findAll(spec, pageable).map(mapper::toDTO);
    }

    @Override
    public List<Store> getAvailableStores() {
        return storeContextService.getAvailableStores();
    }

    @Override
    public List<Repairer> getAvailableRepairers() {
        User currentUser = authService.getCurrentUser();
        if (currentUser instanceof Repairer repairer) {
            return List.of(repairer);
        }
        if (currentUser instanceof Owner owner) {
            // Filter repairers by current store if applicable? 
            // Or just return all repairers of the owner.
            // Usually we want repairers assigned to the current store.
            Long currentStoreId = storeContextService.getCurrentStoreId();
            if (currentStoreId != null) {
                return repairerRepository.findByOwner(owner).stream()
                        .filter(r -> r.getStores().stream().anyMatch(s -> s.getId().equals(currentStoreId)))
                        .toList();
            }
            return repairerRepository.findByOwner(owner);
        }
        return repairerRepository.findAll();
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

    @Override
    @Transactional
    public void finalizePayment(String repairId) {
        Repair repair = repo.findById(repairId)
                .orElseThrow(() -> new ResourceNotFoundException("Repair not found"));
        double totalDiscount = paymentService.getTotalDiscount(repairId);
        factureService.createInvoice(repair, totalDiscount);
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

    private void assignStoreAndRepairer(Repair repair, RepairDTO dto) {
        User currentUser = authService.getCurrentUser();
        Store store = resolveStore(dto.getStoreId(), currentUser);
        Repairer repairer = resolveRepairer(dto.getRepairerId(), currentUser);

        boolean repairerAssignedToStore = repairer.getStores() != null && repairer.getStores().stream()
                .anyMatch(assignedStore -> assignedStore.getId().equals(store.getId()));
        if (!repairerAssignedToStore) {
            throw new RuntimeException("Le réparateur sélectionné n'est pas assigné à ce magasin");
        }

        repair.setStore(store);
        repair.setRepairer(repairer);
    }

    private Store resolveStore(Long storeId, User currentUser) {
        if (storeId == null) {
            throw new RuntimeException("Le magasin est requis");
        }

        Store store = storeRepository.findById(storeId)
                .orElseThrow(() -> new RuntimeException("Magasin introuvable"));

        if (currentUser instanceof Owner owner && !store.getOwner().getId().equals(owner.getId())) {
            throw new RuntimeException("Magasin invalide");
        }
        if (currentUser instanceof Repairer repairer) {
            boolean assigned = repairer.getStores() != null && repairer.getStores().stream()
                    .anyMatch(assignedStore -> assignedStore.getId().equals(store.getId()));
            if (!assigned) {
                throw new RuntimeException("Ce magasin n'est pas assigné à ce réparateur");
            }
        }

        return store;
    }

    private Repairer resolveRepairer(Long repairerId, User currentUser) {
        if (currentUser instanceof Repairer repairer) {
            return repairer;
        }
        if (repairerId == null) {
            throw new RuntimeException("Le réparateur est requis");
        }

        Repairer repairer = repairerRepository.findById(repairerId)
                .orElseThrow(() -> new RuntimeException("Réparateur introuvable"));
        if (currentUser instanceof Owner owner && !repairer.getOwner().getId().equals(owner.getId())) {
            throw new RuntimeException("Réparateur invalide");
        }

        return repairer;
    }

    private Specification<Repair> currentUserScope() {
        User currentUser = authService.getCurrentUser();
        if (currentUser instanceof Repairer repairer) {
            return RepairSpecs.belongsToRepairer(repairer);
        }
        if (currentUser instanceof Owner owner) {
            return RepairSpecs.belongsToOwner(owner);
        }
        if (currentUser.getRole() == UserRole.ADMIN) {
            return null;
        }
        return (root, query, cb) -> cb.disjunction();
    }
}
