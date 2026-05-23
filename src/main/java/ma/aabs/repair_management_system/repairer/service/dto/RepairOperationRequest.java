package ma.aabs.repair_management_system.repairer.service.dto;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import lombok.Data;
import ma.aabs.repair_management_system.repairer.dao.entities.OperationStatus;

import java.math.BigDecimal;

@Data
public class RepairOperationRequest {

    @NotNull(message = "Le magasin est requis")
    private Long storeId;

    @NotBlank(message = "Le device est requis")
    private String device;

    @NotBlank(message = "La panne est requise")
    private String breakdown;

    private String comment;

    private BigDecimal price = BigDecimal.ZERO;

    private OperationStatus status = OperationStatus.EN_ATTENTE;
}
