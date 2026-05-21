package ma.aabs.repair_management_system.repair.dao.entities;

import com.fasterxml.jackson.annotation.JsonIgnore;
import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;
import org.hibernate.annotations.BatchSize;

import java.util.ArrayList;
import java.util.List;

@Data
@AllArgsConstructor
@NoArgsConstructor
@Builder
@Entity
public class RepairDevice {
    @Id @GeneratedValue(strategy = GenerationType.UUID)
    private String id;
    @ManyToOne
    @JsonIgnore
    private Repair repair;

    private String deviceName;
    private String imei;
    private String issue;
    private int status;
    private double price;

    @Builder.Default
    @OneToMany(mappedBy = "repairDevice", cascade = CascadeType.ALL, orphanRemoval = true)
    @OrderBy("createdAt ASC")
    @BatchSize(size = 50)
    private List<DeviceNote> notes = new ArrayList<>();
}
