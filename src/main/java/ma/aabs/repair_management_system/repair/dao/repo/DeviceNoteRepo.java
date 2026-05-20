package ma.aabs.repair_management_system.repair.dao.repo;

import ma.aabs.repair_management_system.repair.dao.entities.DeviceNote;
import org.springframework.data.jpa.repository.JpaRepository;

public interface DeviceNoteRepo extends JpaRepository<DeviceNote, String> {
}
