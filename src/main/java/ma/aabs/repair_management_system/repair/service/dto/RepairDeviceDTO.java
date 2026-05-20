package ma.aabs.repair_management_system.repair.service.dto;

import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotBlank;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class RepairDeviceDTO {
    private String id;
    @NotBlank(message = "Device name is required")
    private String deviceName;
    private String imei;
    @NotBlank(message = "Issue description is required")
    private String issue;
    @Min(value = 0, message = "Price must be non-negative")
    private double price;
    private int status;
    private List<DeviceNoteDTO> notes;
}
