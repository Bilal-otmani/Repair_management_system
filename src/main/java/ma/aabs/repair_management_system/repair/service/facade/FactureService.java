package ma.aabs.repair_management_system.repair.service.facade;

import ma.aabs.repair_management_system.repair.dao.entities.Facture;
import ma.aabs.repair_management_system.repair.dao.entities.Repair;

import java.util.Optional;

public interface FactureService {
    Facture createOrUpdateForRepair(Repair repair);
    Facture createInvoice(Repair repair, double discount);
    Optional<Facture> findByRepairId(String repairId);
}
