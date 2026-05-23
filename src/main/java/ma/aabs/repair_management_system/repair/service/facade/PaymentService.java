package ma.aabs.repair_management_system.repair.service.facade;

import ma.aabs.repair_management_system.repair.service.dto.PaymentDTO;

import java.util.List;

public interface PaymentService {
    List<PaymentDTO> getPaymentsForRepair(String repairId);
    PaymentDTO addPayment(String repairId, double amount, String note, boolean isTip);
    void removePayment(String paymentId);
    double getTotalPaid(String repairId);
    double getTotalDiscount(String repairId);
}
