package ma.aabs.repair_management_system.repair.service.impl;

import lombok.RequiredArgsConstructor;
import ma.aabs.repair_management_system.repair.dao.entities.Facture;
import ma.aabs.repair_management_system.repair.dao.entities.Repair;
import ma.aabs.repair_management_system.repair.dao.repo.RepairRepo;
import ma.aabs.repair_management_system.repair.exception.PdfGenerationException;
import ma.aabs.repair_management_system.repair.exception.ResourceNotFoundException;
import ma.aabs.repair_management_system.repair.exception.ValidationException;
import ma.aabs.repair_management_system.repair.service.facade.FactureService;
import ma.aabs.repair_management_system.repair.service.facade.PdfService;
import org.springframework.stereotype.Service;

@Service
@RequiredArgsConstructor
public class PdfServiceImpl implements PdfService {

    private final FactureService factureService;
    private final RepairRepo repairRepo;
    private final InvoicePdfTemplate invoicePdfTemplate;

    @Override
    public byte[] generateInvoicePdf(String repairId) {
        Repair repair = repairRepo.findById(repairId)
                .orElseThrow(() -> new ResourceNotFoundException("Repair not found: " + repairId));

        Facture facture = factureService.createOrUpdateForRepair(repair);

        try {
            return invoicePdfTemplate.generate(facture);
        } catch (Exception e) {
            throw new PdfGenerationException("Failed to render invoice PDF for repair: " + repairId, e);
        }
    }
}
