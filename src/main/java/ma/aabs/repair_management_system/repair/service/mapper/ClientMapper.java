package ma.aabs.repair_management_system.repair.service.mapper;

import ma.aabs.repair_management_system.repair.dao.mockentities.Client;
import ma.aabs.repair_management_system.repair.service.dto.ClientDTO;
import org.springframework.stereotype.Component;

@Component
public class ClientMapper {

    public ClientDTO toDTO(Client entity) {
        if (entity == null) return null;
        return ClientDTO.builder()
                .id(entity.getId())
                .name(entity.getName())
                .phoneNumber(entity.getPhoneNumber())
                .address(entity.getAddress())
                .build();
    }

    public Client toEntity(ClientDTO dto) {
        if (dto == null) return null;
        return Client.builder()
                .id(dto.getId())
                .name(dto.getName())
                .phoneNumber(dto.getPhoneNumber())
                .address(dto.getAddress())
                .build();
    }
}
