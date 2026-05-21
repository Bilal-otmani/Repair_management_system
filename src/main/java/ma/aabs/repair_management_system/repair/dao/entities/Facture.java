package ma.aabs.repair_management_system.repair.dao.entities;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
@Entity
public class Facture {
    @Id @GeneratedValue(strategy = GenerationType.UUID)
    private String id;
    private LocalDateTime date;
    private double totalAmount;
    private boolean paid;

    @OneToOne
    private Repair repair;
}
