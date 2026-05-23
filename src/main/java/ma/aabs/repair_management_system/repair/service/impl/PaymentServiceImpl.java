package ma.aabs.repair_management_system.repair.service.impl;

import lombok.RequiredArgsConstructor;
import ma.aabs.repair_management_system.repair.dao.entities.Payment;
import ma.aabs.repair_management_system.repair.dao.entities.Repair;
import ma.aabs.repair_management_system.repair.dao.entities.RepairDevice;
import ma.aabs.repair_management_system.repair.dao.repo.PaymentRepo;
import ma.aabs.repair_management_system.repair.dao.repo.RepairRepo;
import ma.aabs.repair_management_system.repair.exception.PaymentValidationException;
import ma.aabs.repair_management_system.repair.exception.ResourceNotFoundException;
import ma.aabs.repair_management_system.repair.service.dto.PaymentDTO;
import ma.aabs.repair_management_system.repair.service.facade.PaymentService;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@RequiredArgsConstructor
public class PaymentServiceImpl implements PaymentService {

    private final PaymentRepo paymentRepo;
    private final RepairRepo repairRepo;

    @Override
    public List<PaymentDTO> getPaymentsForRepair(String repairId) {
        return paymentRepo.findByRepairIdOrderByCreatedAtAsc(repairId)
                .stream()
                .map(this::toDTO)
                .toList();
    }

    @Override
    @Transactional
    public PaymentDTO addPayment(String repairId, double amount, String note, boolean isTip) {
        Repair repair = repairRepo.findById(repairId)
                .orElseThrow(() -> new ResourceNotFoundException("Repair not found"));

        if (!isTip) {
            double totalPrice = repair.getRepairDevices().stream().mapToDouble(RepairDevice::getPrice).sum();
            double totalPaid = repair.getPayments().stream()
                    .filter(p -> !p.isDiscount() && !p.isTip())
                    .mapToDouble(Payment::getAmount)
                    .sum();
            double totalDiscount = repair.getPayments().stream()
                    .filter(Payment::isDiscount)
                    .mapToDouble(p -> -p.getAmount())
                    .sum();
            
            double balance = totalPrice - totalDiscount - totalPaid;
            double absAmount = Math.abs(amount);

            if (amount < 0) { // Discount
                if (absAmount > balance) {
                    throw new PaymentValidationException("Discount cannot exceed the remaining balance (" + balance + " DH)");
                }
            } else { // Standard Payment
                if (absAmount > balance) {
                    throw new PaymentValidationException("Payment cannot exceed the remaining balance (" + balance + " DH). If this is a tip, please mark it as such.");
                }
            }
        }

        Payment payment = Payment.builder()
                .repair(repair)
                .amount(amount)
                .note(note)
                .tip(isTip)
                .build();
        return toDTO(paymentRepo.save(payment));
    }

    @Override
    @Transactional
    public void removePayment(String paymentId) {
        paymentRepo.deleteById(paymentId);
    }

    @Override
    public double getTotalPaid(String repairId) {
        return paymentRepo.findByRepairIdOrderByCreatedAtAsc(repairId)
                .stream()
                .filter(p -> p.getAmount() > 0)
                .mapToDouble(Payment::getAmount)
                .sum();
    }

    @Override
    public double getTotalDiscount(String repairId) {
        return paymentRepo.findByRepairIdOrderByCreatedAtAsc(repairId)
                .stream()
                .filter(p -> p.getAmount() < 0)
                .mapToDouble(p -> -p.getAmount())
                .sum();
    }

    private PaymentDTO toDTO(Payment p) {
        return PaymentDTO.builder()
                .id(p.getId())
                .amount(p.getAmount())
                .note(p.getNote())
                .tip(p.isTip())
                .createdAt(p.getCreatedAt())
                .build();
    }
}
