package ma.aabs.repair_management_system.repair.dao.repo;

import ma.aabs.repair_management_system.repair.dao.entities.Repair;
import org.springframework.data.jpa.repository.JpaRepository;

public interface RepairRepo extends JpaRepository<Repair, String> {
}
