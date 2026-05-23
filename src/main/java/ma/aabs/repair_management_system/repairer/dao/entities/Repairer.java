package ma.aabs.repair_management_system.repairer.dao.entities;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.EqualsAndHashCode;
import ma.aabs.repair_management_system.auth.dao.entities.User;
import ma.aabs.repair_management_system.auth.dao.entities.UserRole;
import ma.aabs.repair_management_system.owner.dao.entities.Owner;
import ma.aabs.repair_management_system.owner.dao.entities.Store;
import ma.aabs.repair_management_system.repair.dao.entities.Repair;

import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;

@Entity
@Table(name = "repairers")
@PrimaryKeyJoinColumn(name = "user_id")
@Data
@EqualsAndHashCode(callSuper = true)
@AllArgsConstructor
public class Repairer extends User {

    private String specialization;

    private Integer experienceYears;

    @Column(precision = 10, scale = 2)
    private BigDecimal hourlyRate;

    private boolean available = true;

    @Column(columnDefinition = "TEXT")
    private String skills;

    private String certification;

    @ManyToMany(fetch = FetchType.LAZY)
    @JoinTable(
            name = "repairer_stores",
            joinColumns = @JoinColumn(name = "repairer_id"),
            inverseJoinColumns = @JoinColumn(name = "store_id")
    )
    private List<Store> stores = new ArrayList<>();

    @ManyToOne
    @JoinColumn(name = "owner_id")
    private Owner owner;

    @OneToMany(mappedBy = "repairer", cascade = CascadeType.ALL, fetch = FetchType.LAZY)
    private List<Repair> repairs = new ArrayList<>();

    // Constructeur par défaut avec rôle REPARATOR
    public Repairer() {
        super();
        this.setRole(UserRole.REPARATOR);
    }

    // Constructeur avec paramètres
    public Repairer(String username, String email, String password, String firstName, String lastName) {
        super(username, email, password, firstName, lastName);
        this.setRole(UserRole.REPARATOR);
    }
}
