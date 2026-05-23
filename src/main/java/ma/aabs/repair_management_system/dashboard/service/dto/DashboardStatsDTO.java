package ma.aabs.repair_management_system.dashboard.service.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.Map;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class DashboardStatsDTO {
    private double totalRevenue;
    private long totalRepairs;
    private long pendingRepairs;
    private long completedRepairs;
    private double totalTips;
    
    // For charts
    private Map<String, Long> monthlyRepairs; // Replacing monthlyRevenue
    private Map<String, Long> repairsByStatus;
    
    // Rankings
    private Map<String, Double> revenueByStore;
    private Map<String, Double> revenueByRepairer;
}
