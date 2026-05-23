package ma.aabs.repair_management_system.repair.dao.entities;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;
import org.hibernate.annotations.CreationTimestamp;

import java.time.LocalDateTime;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
@Entity
public class Payment {
    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    private String id;

    @ManyToOne
    private Repair repair;

    private double amount;

    private String note;

    private boolean tip;

    @CreationTimestamp
    private LocalDateTime createdAt;

    public boolean isDiscount() {
        return amount < 0;
    }

    public boolean isTip() {
        return tip;
    }
}
