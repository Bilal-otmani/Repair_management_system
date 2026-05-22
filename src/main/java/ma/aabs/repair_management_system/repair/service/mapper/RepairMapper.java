package ma.aabs.repair_management_system.repair.service.mapper;

import lombok.RequiredArgsConstructor;
import ma.aabs.repair_management_system.repair.dao.entities.Repair;
import ma.aabs.repair_management_system.repair.service.dto.RepairDTO;
import org.springframework.stereotype.Component;

import java.util.ArrayList;
import java.util.stream.Collectors;

@Component
@RequiredArgsConstructor
public class RepairMapper {

    private final ClientMapper clientMapper;
    private final RepairDeviceMapper deviceMapper;

    public RepairDTO toDTO(Repair entity) {
        if (entity == null) return null;
        return RepairDTO.builder()
                .id(entity.getId())
                .clientId(entity.getClient() != null ? entity.getClient().getId() : null)
                .client(clientMapper.toDTO(entity.getClient()))
                .storeId(entity.getStore() != null ? entity.getStore().getId() : null)
                .storeName(entity.getStore() != null ? entity.getStore().getName() : null)
                .repairerId(entity.getRepairer() != null ? entity.getRepairer().getId() : null)
                .repairerName(entity.getRepairer() != null
                        ? entity.getRepairer().getFirstName() + " " + entity.getRepairer().getLastName()
                        : null)
                .statusGlobal(entity.getStatusGlobal())
                .trackingCode(entity.getTrackingCode())
                .hasFacture(entity.getFacture() != null)
                .createdAt(entity.getCreatedAt())
                .updatedAt(entity.getUpdatedAt())
                .repairDevices(entity.getRepairDevices() != null ? 
                        entity.getRepairDevices().stream()
                                .map(deviceMapper::toDTO)
                                .collect(Collectors.toList()) : new ArrayList<>())
                .build();
    }

    public Repair toEntity(RepairDTO dto) {
        if (dto == null) return null;
        Repair repair = new Repair();
        repair.setId(dto.getId());
        repair.setStatusGlobal(dto.getStatusGlobal());
        repair.setTrackingCode(dto.getTrackingCode());
        repair.setRepairDevices(new ArrayList<>());
        
        if (dto.getRepairDevices() != null) {
            dto.getRepairDevices().forEach(d -> {
                var device = deviceMapper.toEntity(d);
                device.setRepair(repair);
                repair.getRepairDevices().add(device);
            });
        }
        return repair;
    }
}
