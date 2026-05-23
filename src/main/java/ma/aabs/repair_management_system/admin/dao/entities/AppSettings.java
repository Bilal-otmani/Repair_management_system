package ma.aabs.repair_management_system.admin.dao.entities;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Entity
@Table(name = "app_settings")
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class AppSettings {
    @Id
    private String id = "GLOBAL_SETTINGS";

    @Column(nullable = false)
    private String appTitle = "REPMAN";

    private String appLogo; // Path to the logo file
}
