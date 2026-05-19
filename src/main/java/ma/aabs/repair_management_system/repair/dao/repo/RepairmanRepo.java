package ma.aabs.repair_management_system.repair.dao.repo;

import ma.aabs.repair_management_system.repair.dao.mockentities.Repairman;
import org.springframework.data.jpa.repository.JpaRepository;

public interface RepairmanRepo extends JpaRepository<Repairman, String> {
}
