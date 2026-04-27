package ma.aabs.repair_management_system.dao.entity;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.math.BigDecimal;


@Data
@AllArgsConstructor
@NoArgsConstructor
public class Repairer extends User {

    private String specialization;
    private Integer experienceYears;
    private BigDecimal hourlyRate;
    private boolean available = true;
}
