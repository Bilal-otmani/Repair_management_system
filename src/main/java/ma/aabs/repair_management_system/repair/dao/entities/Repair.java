package ma.aabs.repair_management_system.repair.dao.entities;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;
import ma.aabs.repair_management_system.authdash.entity.Repairer;
import ma.aabs.repair_management_system.authdash.entity.Store;
import ma.aabs.repair_management_system.repair.dao.mockentities.Client;

import org.hibernate.annotations.CreationTimestamp;
import org.hibernate.annotations.UpdateTimestamp;
import org.hibernate.annotations.BatchSize;

import java.time.LocalDateTime;
import java.util.List;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
@Entity
public class Repair {
    @Id @GeneratedValue(strategy = GenerationType.UUID)
    private String id;
    @ManyToOne
    private Client client;

    @ManyToOne
    private Store store;

    @ManyToOne
    private Repairer repairer;

    @OneToMany(mappedBy = "repair", cascade = CascadeType.ALL, orphanRemoval = true)
    @BatchSize(size = 20)
    private List<RepairDevice> repairDevices;
    
    @OneToOne(mappedBy = "repair", cascade = CascadeType.REMOVE)
    private Facture facture;
    
    private int statusGlobal;
    private String trackingCode;

    @CreationTimestamp
    private LocalDateTime createdAt;
    
    @UpdateTimestamp
    private LocalDateTime updatedAt;
}
