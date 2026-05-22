package ma.aabs.repair_management_system.repair.service.dto;

import jakarta.validation.Valid;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;
import java.util.List;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class RepairDTO {
    private String id;

    private ClientDTO client;

    private String clientId;
    
    private ClientDTO newClient;

    private Long storeId;
    private String storeName;

    private Long repairerId;
    private String repairerName;
    
    @Valid
    private List<RepairDeviceDTO> repairDevices;
    
    private int statusGlobal;
    private String trackingCode;
    private boolean hasFacture;

    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;

    public String getFormattedDate() {
        if (createdAt == null) return "N/A";
        return createdAt.format(java.time.format.DateTimeFormatter.ofPattern("MMM dd, yyyy"));
    }

    public double getTotalPrice() {
        if (repairDevices == null) return 0.0;
        return repairDevices.stream()
                .mapToDouble(RepairDeviceDTO::getPrice)
                .sum();
    }
}
