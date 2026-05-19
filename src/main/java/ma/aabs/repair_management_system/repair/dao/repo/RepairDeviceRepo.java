package ma.aabs.repair_management_system.repair.dao.repo;

import ma.aabs.repair_management_system.repair.dao.entities.RepairDevice;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface RepairDeviceRepo extends JpaRepository<RepairDevice, String> {
}
