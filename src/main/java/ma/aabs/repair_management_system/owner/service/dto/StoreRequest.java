package ma.aabs.repair_management_system.owner.service.dto;

import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import lombok.Data;

@Data
public class StoreRequest {

    @NotBlank(message = "Le nom du magasin est requis")
    private String name;

    private String address;

    private String phoneNumber;

    private String city;

    private Boolean active = true;

    @NotNull(message = "Le nombre maximum de réparateurs est requis")
    @Min(value = 1, message = "Le nombre maximum doit être au moins 1")
    private Integer maxRepairers;
}
