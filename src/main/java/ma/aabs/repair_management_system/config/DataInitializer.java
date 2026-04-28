//package ma.aabs.repair_management_system.config;
//
//import ma.aabs.repair_management_system.entity.User;
//import ma.aabs.repair_management_system.entity.UserRole;
//import ma.aabs.repair_management_system.entity.UserStatus;
//import ma.aabs.repair_management_system.repository.UserRepository;
//import org.springframework.beans.factory.annotation.Autowired;
//import org.springframework.boot.CommandLineRunner;
//import org.springframework.security.crypto.password.PasswordEncoder;
//import org.springframework.stereotype.Component;
//
//@Component
//public class DataInitializer implements CommandLineRunner {
//
//
//    private UserRepository userRepository;
//
//    private PasswordEncoder passwordEncoder;
//    @Autowired
//    public DataInitializer(UserRepository userRepository, PasswordEncoder passwordEncoder) {
//        this.userRepository = userRepository;
//        this.passwordEncoder = passwordEncoder;
//    }
//
//    @Override
//    public void run(String... args) throws Exception {
//        System.out.println("=== Vérification des utilisateurs ===");
//
//        // Créer admin si pas présent
//        if (!userRepository.existsByUsername("admin")) {
//            User admin = new User();
//            admin.setUsername("admin");
//            admin.setEmail("admin@repair.com");
//            admin.setPassword(passwordEncoder.encode("admin123"));
//            admin.setFirstName("Admin");
//            admin.setLastName("System");
//            admin.setRole(UserRole.ADMIN);
//            admin.setStatus(UserStatus.ACTIVE);
//            admin.setAccountNonExpired(true);
//            admin.setAccountNonLocked(true);
//            admin.setCredentialsNonExpired(true);
//            admin.setEnabled(true);
//            userRepository.save(admin);
//            System.out.println("✅ Admin créé");
//        } else {
//            System.out.println("Admin existe déjà");
//        }
//
//        // Créer owner si pas présent
//        if (!userRepository.existsByUsername("owner")) {
//            User owner = new User();
//            owner.setUsername("owner");
//            owner.setEmail("owner@repair.com");
//            owner.setPassword(passwordEncoder.encode("owner123"));
//            owner.setFirstName("John");
//            owner.setLastName("Owner");
//            owner.setRole(UserRole.OWNER);
//            owner.setStatus(UserStatus.ACTIVE);
//            owner.setAccountNonExpired(true);
//            owner.setAccountNonLocked(true);
//            owner.setCredentialsNonExpired(true);
//            owner.setEnabled(true);
//            userRepository.save(owner);
//            System.out.println("✅ Owner créé");
//        } else {
//            System.out.println("Owner existe déjà");
//        }
//
//        // Créer reparator si pas présent
//        if (!userRepository.existsByUsername("reparator")) {
//            User reparator = new User();
//            reparator.setUsername("reparator");
//            reparator.setEmail("reparator@repair.com");
//            reparator.setPassword(passwordEncoder.encode("reparator123"));
//            reparator.setFirstName("Jane");
//            reparator.setLastName("Reparator");
//            reparator.setRole(UserRole.REPARATOR);
//            reparator.setStatus(UserStatus.ACTIVE);
//            reparator.setAccountNonExpired(true);
//            reparator.setAccountNonLocked(true);
//            reparator.setCredentialsNonExpired(true);
//            reparator.setEnabled(true);
//            userRepository.save(reparator);
//            System.out.println("✅ Reparator créé");
//        } else {
//            System.out.println("Reparator existe déjà");
//        }
//
//        // Créer client si pas présent
//        if (!userRepository.existsByUsername("client")) {
//            User client = new User();
//            client.setUsername("client");
//            client.setEmail("client@repair.com");
//            client.setPassword(passwordEncoder.encode("client123"));
//            client.setFirstName("Test");
//            client.setLastName("Client");
//            client.setRole(UserRole.CLIENT);
//            client.setStatus(UserStatus.ACTIVE);
//            client.setAccountNonExpired(true);
//            client.setAccountNonLocked(true);
//            client.setCredentialsNonExpired(true);
//            client.setEnabled(true);
//            userRepository.save(client);
//            System.out.println("✅ Client créé");
//        } else {
//            System.out.println("Client existe déjà");
//        }
//
//        // Mettre à jour les utilisateurs avec des rôles null (sans suppression)
//        userRepository.findAll().forEach(user -> {
//            if (user.getRole() == null) {
//                System.out.println("⚠️ Correction du rôle pour: " + user.getUsername());
//                user.setRole(UserRole.CLIENT);
//                userRepository.save(user);
//            }
//        });
//
//        // Afficher tous les utilisateurs
//        System.out.println("\n=== Liste des utilisateurs ===");
//        userRepository.findAll().forEach(user -> {
//            System.out.println("Username: " + user.getUsername() +
//                    ", Role: " + user.getRole() +
//                    ", Email: " + user.getEmail());
//        });
//        System.out.println("=== Initialisation terminée ===\n");
//    }
//}