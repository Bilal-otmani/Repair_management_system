package ma.aabs.repair_management_system.authdash.dto;

import jakarta.validation.constraints.NotBlank;
import lombok.Data;

@Data
public class StoreRequest {

    @NotBlank(message = "Le nom du magasin est requis")
    private String name;

    private String address;

    private String phoneNumber;

    private String city;

    private Boolean active = true;
}
