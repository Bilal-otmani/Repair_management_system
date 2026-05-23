package ma.aabs.repair_management_system.auth.service.dto;

import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;
import lombok.Data;
import org.springframework.web.multipart.MultipartFile;
import ma.aabs.repair_management_system.auth.dao.entities.UserRole;

@Data
public class RegisterRequest {

    @NotBlank(message = "Le nom d'utilisateur est requis")
    @Size(min = 3, max = 50, message = "Le nom d'utilisateur doit contenir entre 3 et 50 caractères")
    private String username;

    @NotBlank(message = "L'email est requis")
    @Email(message = "Format d'email invalide")
    private String email;

    @NotBlank(message = "Le mot de passe est requis")
    @Size(min = 6, message = "Le mot de passe doit contenir au moins 6 caractères")
    private String password;

    @NotBlank(message = "La confirmation du mot de passe est requise")
    @Size(min = 6, message = "La confirmation du mot de passe doit contenir au moins 6 caractères")
    private String confirmPassword;

    @NotBlank(message = "Le prénom est requis")
    private String firstName;

    @NotBlank(message = "Le nom est requis")
    private String lastName;

    private String phoneNumber;
    private String address;

    // Champs spécifiques pour OWNER
    private String companyName;
    private String taxNumber;
    private String businessLicense;
    private String website;
    private String companyDescription;

    private MultipartFile profileImageFile;
}