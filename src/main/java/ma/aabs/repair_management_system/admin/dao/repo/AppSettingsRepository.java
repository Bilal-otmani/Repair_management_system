package ma.aabs.repair_management_system.admin.dao.repo;

import ma.aabs.repair_management_system.admin.dao.entities.AppSettings;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface AppSettingsRepository extends JpaRepository<AppSettings, String> {
}
