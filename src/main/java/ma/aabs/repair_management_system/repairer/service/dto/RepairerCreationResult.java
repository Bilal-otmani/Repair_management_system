package ma.aabs.repair_management_system.repairer.service.dto;

import lombok.AllArgsConstructor;
import lombok.Data;
import ma.aabs.repair_management_system.repairer.dao.entities.Repairer;

@Data
@AllArgsConstructor
public class RepairerCreationResult {

    private Repairer repairer;

    private String generatedPassword;
}
