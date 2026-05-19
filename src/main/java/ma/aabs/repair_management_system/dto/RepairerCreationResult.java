package ma.aabs.repair_management_system.dto;

import lombok.AllArgsConstructor;
import lombok.Data;
import ma.aabs.repair_management_system.entity.Repairer;

@Data
@AllArgsConstructor
public class RepairerCreationResult {

    private Repairer repairer;

    private String generatedPassword;
}
