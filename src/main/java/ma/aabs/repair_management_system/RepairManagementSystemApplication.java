package ma.aabs.repair_management_system;

import ma.aabs.repair_management_system.authdash.security.JwtAuthenticationFilter;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.context.annotation.Bean;

@SpringBootApplication
public class RepairManagementSystemApplication {

    @Bean
    public JwtAuthenticationFilter jwtAuthenticationFilter() {
        return new JwtAuthenticationFilter();
    }

    public static void main(String[] args) {
        SpringApplication.run(RepairManagementSystemApplication.class, args);
    }

}