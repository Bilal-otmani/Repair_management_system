package ma.aabs.repair_management_system.repair.service.mapper;

import lombok.RequiredArgsConstructor;
import ma.aabs.repair_management_system.repair.dao.entities.RepairDevice;
import ma.aabs.repair_management_system.repair.service.dto.RepairDeviceDTO;
import org.springframework.stereotype.Component;

import java.util.List;

@Component
@RequiredArgsConstructor
public class RepairDeviceMapper {

    private final DeviceNoteMapper noteMapper;

    public RepairDeviceDTO toDTO(RepairDevice entity) {
        if (entity == null) return null;
        return RepairDeviceDTO.builder()
                .id(entity.getId())
                .deviceName(entity.getDeviceName())
                .imei(entity.getImei())
                .issue(entity.getIssue())
                .price(entity.getPrice())
                .status(entity.getStatus())
                .notes(entity.getNotes() != null
                        ? entity.getNotes().stream().map(noteMapper::toDTO).toList()
                        : List.of())
                .build();
    }

    public RepairDevice toEntity(RepairDeviceDTO dto) {
        if (dto == null) return null;
        return RepairDevice.builder()
                .id(dto.getId())
                .deviceName(dto.getDeviceName())
                .imei(dto.getImei())
                .issue(dto.getIssue())
                .price(dto.getPrice())
                .status(dto.getStatus())
                .build();
    }
}
