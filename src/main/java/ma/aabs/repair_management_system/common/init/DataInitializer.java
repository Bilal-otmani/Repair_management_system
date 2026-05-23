package ma.aabs.repair_management_system.common.init;

import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import ma.aabs.repair_management_system.admin.dao.entities.AppSettings;
import ma.aabs.repair_management_system.admin.dao.repo.AppSettingsRepository;
import ma.aabs.repair_management_system.auth.dao.entities.User;
import ma.aabs.repair_management_system.auth.dao.entities.UserRole;
import ma.aabs.repair_management_system.auth.dao.entities.UserStatus;
import ma.aabs.repair_management_system.auth.dao.repo.UserRepository;
import ma.aabs.repair_management_system.owner.dao.entities.Owner;
import ma.aabs.repair_management_system.owner.dao.entities.Store;
import ma.aabs.repair_management_system.owner.dao.repo.OwnerRepository;
import ma.aabs.repair_management_system.owner.dao.repo.StoreRepository;
import ma.aabs.repair_management_system.repair.dao.entities.Client;
import ma.aabs.repair_management_system.repair.dao.entities.Payment;
import ma.aabs.repair_management_system.repair.dao.entities.Repair;
import ma.aabs.repair_management_system.repair.dao.entities.RepairDevice;
import ma.aabs.repair_management_system.repair.dao.repo.ClientRepo;
import ma.aabs.repair_management_system.repair.dao.repo.RepairRepo;
import ma.aabs.repair_management_system.repair.util.Utils;
import ma.aabs.repair_management_system.repairer.dao.entities.Repairer;
import ma.aabs.repair_management_system.repairer.dao.repo.RepairerRepository;
import org.springframework.boot.CommandLineRunner;
import org.springframework.core.annotation.Order;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.time.temporal.ChronoUnit;
import java.util.ArrayList;
import java.util.List;
import java.util.Random;

@Component
@RequiredArgsConstructor
@Slf4j
@Order(1)
public class DataInitializer implements CommandLineRunner {

    private final UserRepository userRepository;
    private final AppSettingsRepository settingsRepository;
    private final ClientRepo clientRepo;
    private final RepairRepo repairRepo;
    private final StoreRepository storeRepository;
    private final RepairerRepository repairerRepository;
    private final OwnerRepository ownerRepository;
    private final PasswordEncoder passwordEncoder;

    private final Random random = new Random();

    @Override
    @Transactional
    public void run(String... args) {
        log.info("=== System Initialization Started ===");

        // 1. App Settings
        initializeSettings();

        // 2. Base Users
        if (userRepository.count() == 0) {
            initializeBaseUsers();
        }

        // 3. Seed Repairs Data
        if (repairRepo.count() < 300) {
            seedRepairsData();
        }

        log.info("=== System Initialization Completed ===");
    }

    private void initializeSettings() {
        if (settingsRepository.count() == 0) {
            settingsRepository.save(AppSettings.builder()
                    .id("GLOBAL_SETTINGS")
                    .appTitle("REPMAN")
                    .appLogo(null)
                    .build());
            log.info("✅ Global settings initialized");
        }
    }

    private void initializeBaseUsers() {
        log.info("Initializing base users...");

        // ADMIN
        User admin = new User();
        admin.setUsername("admin");
        admin.setEmail("admin@repair.ma");
        admin.setPassword(passwordEncoder.encode("admin123"));
        admin.setFirstName("Admin");
        admin.setLastName("System");
        admin.setRole(UserRole.ADMIN);
        admin.setStatus(UserStatus.ACTIVE);
        admin.setEnabled(true);
        admin.setAccountNonExpired(true);
        admin.setAccountNonLocked(true);
        admin.setCredentialsNonExpired(true);
        userRepository.save(admin);
        log.info("✅ Admin created (admin/admin123)");

        // OWNER
        Owner owner = new Owner();
        owner.setUsername("owner");
        owner.setEmail("owner@repair.ma");
        owner.setPassword(passwordEncoder.encode("owner123"));
        owner.setFirstName("Saad");
        owner.setLastName("Business");
        owner.setRole(UserRole.OWNER);
        owner.setStatus(UserStatus.ACTIVE);
        owner.setEnabled(true);
        owner.setAccountNonExpired(true);
        owner.setAccountNonLocked(true);
        owner.setCredentialsNonExpired(true);
        owner.setCompanyName("Smart Repair Solutions");
        userRepository.save(owner);
        log.info("✅ Owner created (owner/owner123)");
    }

    private void seedRepairsData() {
        log.info("🚀 Seeding realistic repair data...");
        
        Owner owner = ownerRepository.findByUsername("owner")
                .orElse(ownerRepository.findAll().stream().findFirst().orElse(null));
        
        if (owner == null) {
            log.error("Could not find owner for seeding");
            return;
        }

        // Setup security context for any service calls that might need it
        SecurityContextHolder.getContext().setAuthentication(
            new UsernamePasswordAuthenticationToken(owner.getUsername(), null, owner.getAuthorities())
        );

        try {
            List<Store> stores = storeRepository.findByOwner(owner);
            if (stores.isEmpty()) stores = createSampleStores(owner);

            List<Repairer> repairers = repairerRepository.findByOwner(owner);
            if (repairers.isEmpty()) repairers = createSampleRepairers(owner, stores);

            List<Client> clients = seedClients(50);

            String[] phoneModels = {"iPhone 15 Pro", "Samsung S24", "Pixel 8", "Xiaomi 14", "OnePlus 12"};
            String[] issues = {"Écran cassé", "Batterie HS", "Charge lente", "Système bloqué"};

            LocalDateTime now = LocalDateTime.now();

            for (int i = 0; i < 300; i++) {
                Client client = clients.get(random.nextInt(clients.size()));
                Repairer repairer = repairers.get(random.nextInt(repairers.size()));
                List<Store> assignedStores = repairer.getStores();
                if (assignedStores.isEmpty()) continue;
                Store store = assignedStores.get(random.nextInt(assignedStores.size()));
                
                int status = random.nextInt(4);
                LocalDateTime createdAt = now.minus(random.nextInt(180), ChronoUnit.DAYS)
                                             .minus(random.nextInt(24), ChronoUnit.HOURS);

                Repair repair = Repair.builder()
                        .client(client)
                        .store(store)
                        .repairer(repairer)
                        .statusGlobal(status)
                        .trackingCode(Utils.generateTrackingCode())
                        .createdAt(createdAt)
                        .updatedAt(createdAt.plus(random.nextInt(48), ChronoUnit.HOURS))
                        .repairDevices(new ArrayList<>())
                        .payments(new ArrayList<>())
                        .build();

                double totalPrice = 0;
                int deviceCount = random.nextInt(10) > 8 ? 2 : 1;
                for (int j = 0; j < deviceCount; j++) {
                    double price = 200 + random.nextInt(1200);
                    totalPrice += price;
                    RepairDevice device = RepairDevice.builder()
                            .deviceName(phoneModels[random.nextInt(phoneModels.length)])
                            .imei(generateRandomIMEI())
                            .issue(issues[random.nextInt(issues.length)])
                            .price(price)
                            .status(status == 1 || status == 3 ? 2 : (status == 2 ? 3 : random.nextInt(2))) 
                            .repair(repair)
                            .build();
                    repair.getRepairDevices().add(device);
                }

                if (status == 1 || status == 3) {
                    Payment payment = Payment.builder()
                            .repair(repair)
                            .amount(totalPrice)
                            .note("Paiement complet")
                            .createdAt(repair.getUpdatedAt().plusMinutes(30))
                            .build();
                    repair.getPayments().add(payment);

                    if (random.nextInt(10) > 7) {
                        Payment tip = Payment.builder()
                                .repair(repair)
                                .amount(20 + random.nextInt(80))
                                .note("Pourboire")
                                .tip(true)
                                .createdAt(payment.getCreatedAt().plusMinutes(5))
                                .build();
                        repair.getPayments().add(tip);
                    }
                } else if (status == 0 && random.nextBoolean()) {
                    Payment advance = Payment.builder()
                            .repair(repair)
                            .amount(100 + random.nextInt(200))
                            .note("Avance")
                            .createdAt(repair.getCreatedAt().plusHours(1))
                            .build();
                    repair.getPayments().add(advance);
                }

                repairRepo.save(repair);
            }
            log.info("✅ 300 repairs seeded successfully!");
        } finally {
            SecurityContextHolder.clearContext();
        }
    }

    private List<Store> createSampleStores(Owner owner) {
        String[] cities = {"Casablanca", "Marrakech", "Rabat", "Tanger", "Agadir"};
        List<Store> stores = new ArrayList<>();
        for (String city : cities) {
            Store store = new Store();
            store.setName("iFix " + city);
            store.setAddress("Avenue Mohammed V, " + city);
            store.setCity(city);
            store.setPhoneNumber("05" + (22000000 + random.nextInt(70000000)));
            store.setOwner(owner);
            store.setActive(true);
            store.setMaxRepairers(5);
            stores.add(storeRepository.save(store));
        }
        return stores;
    }

    private List<Repairer> createSampleRepairers(Owner owner, List<Store> stores) {
        String[] names = {"Yassine", "Anas", "Meryem", "Zouhair", "Nabil", "Salma"};
        List<Repairer> repairers = new ArrayList<>();
        for (String name : names) {
            Repairer repairer = new Repairer();
            repairer.setUsername(name.toLowerCase() + random.nextInt(100));
            repairer.setEmail(repairer.getUsername() + "@repair.ma");
            repairer.setPassword(passwordEncoder.encode("password123"));
            repairer.setFirstName(name);
            repairer.setLastName("Technicien");
            repairer.setRole(UserRole.REPARATOR);
            repairer.setStatus(UserStatus.ACTIVE);
            repairer.setEnabled(true);
            repairer.setOwner(owner);
            int s1 = random.nextInt(stores.size());
            repairer.getStores().add(stores.get(s1));
            if (random.nextBoolean()) {
                int s2 = random.nextInt(stores.size());
                if (s1 != s2) repairer.getStores().add(stores.get(s2));
            }
            repairers.add(repairerRepository.save(repairer));
        }
        return repairers;
    }

    private List<Client> seedClients(int count) {
        String[] firstNames = {"Ahmed", "Fatima", "Mohamed", "Sanaa", "Youssef", "Layla", "Omar", "Khadija", "Hamza", "Zineb"};
        String[] lastNames = {"Alaoui", "Bennani", "Idrissi", "Mansouri", "Tazi", "El Amrani", "Chraibi", "Filali"};
        List<Client> clients = new ArrayList<>();
        for (int i = 0; i < count; i++) {
            clients.add(clientRepo.save(Client.builder()
                    .name(firstNames[random.nextInt(firstNames.length)] + " " + lastNames[random.nextInt(lastNames.length)])
                    .phoneNumber("06" + (10000000 + random.nextInt(90000000)))
                    .address("Quartier " + (1 + random.nextInt(10)) + ", Maroc")
                    .build()));
        }
        return clients;
    }

    private String generateRandomIMEI() {
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < 15; i++) {
            sb.append(random.nextInt(10));
        }
        return sb.toString();
    }
}
