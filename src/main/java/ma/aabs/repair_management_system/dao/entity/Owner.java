package ma.aabs.repair_management_system.dao.entity;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class Owner extends User {
    private String companyName;
    private String taxNumber;
    private String businessLicense;
}
