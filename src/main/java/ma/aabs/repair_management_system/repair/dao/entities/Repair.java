package ma.aabs.repair_management_system.repair.entities;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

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
    private Repairman repairman;
    @OneToMany
    private List<RepairDevice> repairDevices;
}
