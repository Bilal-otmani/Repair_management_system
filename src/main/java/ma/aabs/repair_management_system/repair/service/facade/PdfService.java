package ma.aabs.repair_management_system.repair.service.facade;

public interface PdfService {
    byte[] generateInvoicePdf(String repairId);
}
