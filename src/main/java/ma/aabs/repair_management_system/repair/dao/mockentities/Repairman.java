package ma.aabs.repair_management_system.repair.dao.mockentities;

import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Entity
@Data
@AllArgsConstructor
@NoArgsConstructor
@Builder
public class Repairman {
    @Id @GeneratedValue(strategy = GenerationType.UUID)
    private String id;
    /*to be deleted*/
}
