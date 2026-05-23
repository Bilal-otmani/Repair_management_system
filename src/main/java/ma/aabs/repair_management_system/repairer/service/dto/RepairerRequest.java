package ma.aabs.repair_management_system.repairer.service.dto;

import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotEmpty;
import lombok.Data;
import org.springframework.web.multipart.MultipartFile;

import java.math.BigDecimal;
import java.util.List;

@Data
public class RepairerRequest {

    @NotBlank(message = "Le nom d'utilisateur est requis")
    private String username;

    @NotBlank(message = "L'email est requis")
    @Email(message = "Format d'email invalide")
    private String email;

    @NotBlank(message = "Le prénom est requis")
    private String firstName;

    @NotBlank(message = "Le nom est requis")
    private String lastName;

    private String phoneNumber;

    private String address;

    private String specialization;

    private Integer experienceYears;

    private BigDecimal hourlyRate;

    private String skills;

    private String certification;

    @NotEmpty(message = "Au moins un magasin est requis")
    private List<Long> storeIds;

    private MultipartFile profileImageFile;
}
