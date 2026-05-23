package ma.aabs.repair_management_system.repair.service.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class PaymentDTO {
    private String id;
    private double amount;
    private String note;
    private boolean tip;
    private LocalDateTime createdAt;

    public boolean isDiscount() {
        return amount < 0;
    }

    public boolean isTip() {
        return tip;
    }

    public double getAbsoluteAmount() {
        return Math.abs(amount);
    }

    public String getFormattedDate() {
        if (createdAt == null) return "";
        return createdAt.format(DateTimeFormatter.ofPattern("MMM dd, HH:mm"));
    }
}
