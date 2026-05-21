package ma.aabs.repair_management_system.authdash.entity;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.math.BigDecimal;
import java.time.LocalDateTime;

@Entity
@Table(name = "repair_operations")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class RepairOperation {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false)
    private String device;

    @Column(nullable = false)
    private String breakdown;

    @Column(columnDefinition = "TEXT")
    private String comment;

    @Column(precision = 10, scale = 2)
    private BigDecimal price = BigDecimal.ZERO;

    @Enumerated(EnumType.STRING)
    private OperationStatus status = OperationStatus.EN_ATTENTE;

    private LocalDateTime createdAt;

    private LocalDateTime updatedAt;

    @ManyToOne
    @JoinColumn(name = "repairer_id", nullable = false)
    private Repairer repairer;

    @ManyToOne
    @JoinColumn(name = "store_id", nullable = false)
    private Store store;

    @PrePersist
    protected void onCreate() {
        createdAt = LocalDateTime.now();
        updatedAt = LocalDateTime.now();
        if (price == null) {
            price = BigDecimal.ZERO;
        }
        if (status == null) {
            status = OperationStatus.EN_ATTENTE;
        }
    }

    @PreUpdate
    protected void onUpdate() {
        updatedAt = LocalDateTime.now();
    }
}
