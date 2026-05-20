package ma.aabs.repair_management_system.repair.service.mapper;

import ma.aabs.repair_management_system.repair.dao.entities.DeviceNote;
import ma.aabs.repair_management_system.repair.service.dto.DeviceNoteDTO;
import org.springframework.stereotype.Component;

@Component
public class DeviceNoteMapper {

    public DeviceNoteDTO toDTO(DeviceNote entity) {
        if (entity == null) return null;
        return DeviceNoteDTO.builder()
                .id(entity.getId())
                .content(entity.getContent())
                .createdAt(entity.getCreatedAt())
                .build();
    }
}
