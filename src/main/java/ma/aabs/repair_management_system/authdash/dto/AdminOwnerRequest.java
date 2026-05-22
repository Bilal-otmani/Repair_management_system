package ma.aabs.repair_management_system.authdash.dto;

import lombok.Data;

@Data
public class AdminOwnerRequest {

    private String username;

    private String email;

    private String password;

    private String confirmPassword;

    private String firstName;

    private String lastName;

    private String phoneNumber;

    private String address;

    private String companyName;

    private String taxNumber;

    private String businessLicense;

    private String website;

    private String companyDescription;
}
