package ma.aabs.repair_management_system.repair.service.impl;

import lombok.RequiredArgsConstructor;
import ma.aabs.repair_management_system.repair.dao.entities.Facture;
import ma.aabs.repair_management_system.repair.dao.entities.Repair;
import ma.aabs.repair_management_system.repair.dao.entities.RepairDevice;
import ma.aabs.repair_management_system.repair.dao.repo.FactureRepo;
import ma.aabs.repair_management_system.repair.service.facade.FactureService;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.Optional;

@Service
@RequiredArgsConstructor
public class FactureServiceImpl implements FactureService {

    private final FactureRepo factureRepo;

    @Override
    @Transactional
    public Facture createOrUpdateForRepair(Repair repair) {
        Facture facture = factureRepo.findByRepairId(repair.getId())
                .orElse(Facture.builder()
                        .repair(repair)
                        .date(LocalDateTime.now())
                        .paid(false)
                        .build());

        double totalAmount = repair.getRepairDevices().stream()
                .mapToDouble(RepairDevice::getPrice)
                .sum();
        
        facture.setTotalAmount(totalAmount);
        return factureRepo.save(facture);
    }

    @Override
    @Transactional
    public Facture createInvoice(Repair repair, double discount) {
        Facture facture = factureRepo.findByRepairId(repair.getId())
                .orElse(Facture.builder()
                        .repair(repair)
                        .build());

        double totalAmount = repair.getRepairDevices().stream()
                .mapToDouble(RepairDevice::getPrice)
                .sum();

        facture.setTotalAmount(Math.max(0, totalAmount - discount));
        facture.setPaid(true);
        facture.setDate(LocalDateTime.now());
        return factureRepo.save(facture);
    }

    @Override
    public Optional<Facture> findByRepairId(String repairId) {
        return factureRepo.findByRepairId(repairId);
    }
}
