package ma.aabs.repair_management_system.repair.service.facade;

import ma.aabs.repair_management_system.repair.service.dto.DeviceNoteDTO;
import ma.aabs.repair_management_system.repair.service.dto.RepairDTO;
import ma.aabs.repair_management_system.repairer.dao.entities.Repairer;
import ma.aabs.repair_management_system.owner.dao.entities.Store;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;

import java.util.List;

public interface RepairService {
    RepairDTO create(RepairDTO repairDTO);
    RepairDTO update(String id, RepairDTO repairDTO);
    void delete(String id);
    RepairDTO findById(String id);
    RepairDTO findByTrackingCode(String trackingCode);
    RepairDTO findByClientInput(String input);
    List<RepairDTO> findAll();
    Page<RepairDTO> search(String query, Integer status, Long storeId, Long repairerId, Pageable pageable);
    List<Store> getAvailableStores();
    List<Repairer> getAvailableRepairers();
    void updateDeviceStatus(String deviceId, int status);
    void updateRepairStatus(String repairId, int status);
    DeviceNoteDTO addDeviceNote(String deviceId, String content);
    void finalizePayment(String repairId);
}
