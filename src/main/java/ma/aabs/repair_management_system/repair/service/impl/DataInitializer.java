package ma.aabs.repair_management_system.repair.service.impl;

import lombok.RequiredArgsConstructor;
import ma.aabs.repair_management_system.authdash.entity.Repairer;
import ma.aabs.repair_management_system.authdash.entity.Store;
import ma.aabs.repair_management_system.authdash.repository.RepairerRepository;
import ma.aabs.repair_management_system.authdash.repository.StoreRepository;
import ma.aabs.repair_management_system.repair.dao.mockentities.Client;
import ma.aabs.repair_management_system.repair.dao.repo.ClientRepo;
import ma.aabs.repair_management_system.repair.dao.repo.RepairRepo;
import ma.aabs.repair_management_system.repair.service.dto.RepairDTO;
import ma.aabs.repair_management_system.repair.service.dto.RepairDeviceDTO;
import ma.aabs.repair_management_system.repair.service.facade.RepairService;
import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;

import java.util.ArrayList;
import java.util.List;
import java.util.Random;

@Component
@RequiredArgsConstructor
public class DataInitializer implements CommandLineRunner {

    private final ClientRepo clientRepo;
    private final RepairRepo repairRepo;
    private final RepairService repairService;
    private final StoreRepository storeRepository;
    private final RepairerRepository repairerRepository;

    @Override
    public void run(String... args) throws Exception {
        // Repairs are now scoped to authenticated owners/repairers and assigned stores.
        // Seeded demo repairs are skipped to avoid creating records outside that context.
    }

    private void seedData(int count) {
        Random random = new Random();
        String[] firstNames = {"Ahmed", "Fatima", "Mohamed", "Sanaa", "Youssef", "Layla", "Omar", "Khadija", "Hamza", "Zineb"};
        String[] lastNames = {"Alaoui", "Bennani", "Idrissi", "Mansouri", "Tazi", "El Amrani", "Chraibi", "Filali"};
        String[] devices = {"iPhone 13", "Samsung S21", "MacBook Pro", "HP Pavilion", "iPad Air", "Dell XPS", "Nintendo Switch", "PlayStation 5"};
        String[] issues = {"Broken Screen", "Battery Replacement", "Water Damage", "Software Crash", "Charging Port", "Keyboard Fix", "Overheating"};
        List<Repairer> repairers = repairerRepository.findAll();
        List<Store> stores = storeRepository.findAll();
        if (repairers.isEmpty() || stores.isEmpty()) {
            return;
        }

        List<Client> clients = new ArrayList<>();
        if (clientRepo.count() < 50) {
            for (int i = 0; i < 50; i++) {
                clients.add(clientRepo.save(Client.builder()
                        .name(firstNames[random.nextInt(firstNames.length)] + " " + lastNames[random.nextInt(lastNames.length)])
                        .phoneNumber("06" + (10000000 + random.nextInt(90000000)))
                        .address("Marrakech, Morocco")
                        .build()));
            }
        } else {
            clients = clientRepo.findAll();
        }

        for (int i = 0; i < count; i++) {
            Client client = clients.get(random.nextInt(clients.size()));
            Repairer repairer = repairers.get(random.nextInt(repairers.size()));
            List<Store> assignedStores = repairer.getStores();
            if (assignedStores == null || assignedStores.isEmpty()) {
                continue;
            }
            Store store = assignedStores.get(random.nextInt(assignedStores.size()));
            
            RepairDTO repairDTO = RepairDTO.builder()
                    .clientId(client.getId())
                    .storeId(store.getId())
                    .repairerId(repairer.getId())
                    .statusGlobal(random.nextInt(3))
                    .repairDevices(new ArrayList<>())
                    .build();

            int deviceCount = 1 + random.nextInt(3);
            for (int j = 0; j < deviceCount; j++) {
                repairDTO.getRepairDevices().add(RepairDeviceDTO.builder()
                        .deviceName(devices[random.nextInt(devices.length)])
                        .imei(String.valueOf(100000000000000L + random.nextLong(900000000000000L)))
                        .issue(issues[random.nextInt(issues.length)])
                        .price(100 + random.nextInt(2000))
                        .status(repairDTO.getStatusGlobal())
                        .build());
            }

            repairService.create(repairDTO);
        }
    }
}
