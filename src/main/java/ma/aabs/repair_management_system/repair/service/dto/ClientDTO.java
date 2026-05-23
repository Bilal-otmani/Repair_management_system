package ma.aabs.repair_management_system.repair.service.dto;

import jakarta.validation.constraints.NotBlank;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class ClientDTO {
    private String id;
    @NotBlank(message = "Client name is required")
    private String name;
    @NotBlank(message = "Phone number is required")
    private String phoneNumber;
    private String address;
    private String profileImage;
    private org.springframework.web.multipart.MultipartFile profileImageFile;
}
