package ma.aabs.repair_management_system.dashboard.service.impl;

import lombok.RequiredArgsConstructor;
import ma.aabs.repair_management_system.auth.dao.entities.User;
import ma.aabs.repair_management_system.auth.service.impl.AuthService;
import ma.aabs.repair_management_system.dashboard.service.dto.DashboardStatsDTO;
import ma.aabs.repair_management_system.dashboard.service.facade.DashboardService;
import ma.aabs.repair_management_system.owner.dao.entities.Owner;
import ma.aabs.repair_management_system.repair.dao.entities.Payment;
import ma.aabs.repair_management_system.repair.dao.entities.Repair;
import ma.aabs.repair_management_system.repair.dao.repo.RepairRepo;
import ma.aabs.repair_management_system.repair.dao.specs.RepairSpecs;
import ma.aabs.repair_management_system.repairer.dao.entities.Repairer;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;

import java.time.format.TextStyle;
import java.util.*;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class DashboardServiceImpl implements DashboardService {

    private final RepairRepo repairRepo;
    private final AuthService authService;

    @Override
    public DashboardStatsDTO getStats() {
        User currentUser = authService.getCurrentUser();
        Specification<Repair> spec = currentUserScope(currentUser);
        List<Repair> repairs = repairRepo.findAll(spec);

        double totalRevenue = repairs.stream()
                .flatMap(r -> r.getPayments().stream())
                .filter(p -> !p.isDiscount() && !p.isTip())
                .mapToDouble(Payment::getAmount)
                .sum();

        double totalTips = repairs.stream()
                .flatMap(r -> r.getPayments().stream())
                .filter(Payment::isTip)
                .mapToDouble(Payment::getAmount)
                .sum();

        long totalRepairs = repairs.size();
        long pendingRepairs = repairs.stream().filter(r -> r.getStatusGlobal() == 0).count();
        long completedRepairs = repairs.stream().filter(r -> r.getStatusGlobal() == 1).count();

        // Monthly Repair Trends (Volume instead of Revenue)
        Map<String, Long> monthlyRepairs = new LinkedHashMap<>();
        repairs.stream()
                .sorted(Comparator.comparing(Repair::getCreatedAt))
                .forEach(r -> {
                    String month = r.getCreatedAt().getMonth().getDisplayName(TextStyle.SHORT, Locale.ENGLISH);
                    monthlyRepairs.put(month, monthlyRepairs.getOrDefault(month, 0L) + 1);
                });

        // Repairs by Status
        Map<String, Long> repairsByStatus = new HashMap<>();
        repairsByStatus.put("Pending", pendingRepairs);
        repairsByStatus.put("Completed", completedRepairs);
        repairsByStatus.put("Canceled", repairs.stream().filter(r -> r.getStatusGlobal() == 2).count());
        repairsByStatus.put("Delivered", repairs.stream().filter(r -> r.getStatusGlobal() == 3).count());

        // Revenue by Store
        Map<String, Double> revenueByStore = new HashMap<>();
        repairs.forEach(r -> {
            double repairRevenue = r.getPayments().stream()
                    .filter(p -> !p.isDiscount() && !p.isTip())
                    .mapToDouble(Payment::getAmount)
                    .sum();
            String storeName = r.getStore() != null ? r.getStore().getName() : "Unknown";
            revenueByStore.put(storeName, revenueByStore.getOrDefault(storeName, 0.0) + repairRevenue);
        });

        // Revenue by Repairer
        Map<String, Double> revenueByRepairer = new HashMap<>();
        repairs.forEach(r -> {
            double repairRevenue = r.getPayments().stream()
                    .filter(p -> !p.isDiscount() && !p.isTip())
                    .mapToDouble(Payment::getAmount)
                    .sum();
            String techName = r.getRepairer() != null ? r.getRepairer().getFirstName() + " " + r.getRepairer().getLastName() : "Unassigned";
            revenueByRepairer.put(techName, revenueByRepairer.getOrDefault(techName, 0.0) + repairRevenue);
        });

        return DashboardStatsDTO.builder()
                .totalRevenue(totalRevenue)
                .totalRepairs(totalRepairs)
                .pendingRepairs(pendingRepairs)
                .completedRepairs(completedRepairs)
                .totalTips(totalTips)
                .monthlyRepairs(monthlyRepairs)
                .repairsByStatus(repairsByStatus)
                .revenueByStore(revenueByStore)
                .revenueByRepairer(revenueByRepairer)
                .build();
    }

    private Specification<Repair> currentUserScope(User currentUser) {
        if (currentUser instanceof Repairer repairer) {
            return RepairSpecs.belongsToRepairer(repairer);
        }
        if (currentUser instanceof Owner owner) {
            return RepairSpecs.belongsToOwner(owner);
        }
        return null;
    }
}
