package ma.aabs.repair_management_system.authdash.service;

import ma.aabs.repair_management_system.authdash.dto.RepairerCreationResult;
import ma.aabs.repair_management_system.authdash.dto.RepairerRequest;
import ma.aabs.repair_management_system.authdash.dto.StoreRequest;
import ma.aabs.repair_management_system.authdash.entity.Owner;
import ma.aabs.repair_management_system.authdash.entity.Repairer;
import ma.aabs.repair_management_system.authdash.entity.Store;
import ma.aabs.repair_management_system.authdash.entity.User;
import ma.aabs.repair_management_system.authdash.repository.RepairOperationRepository;
import ma.aabs.repair_management_system.authdash.repository.RepairerRepository;
import ma.aabs.repair_management_system.authdash.repository.StoreRepository;
import ma.aabs.repair_management_system.authdash.repository.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.security.SecureRandom;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

@Service
public class OwnerService {

    private static final String PASSWORD_CHARS = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789";

    @Autowired
    private AuthService authService;

    @Autowired
    private StoreRepository storeRepository;

    @Autowired
    private RepairerRepository repairerRepository;

    @Autowired
    private RepairOperationRepository operationRepository;

    @Autowired
    private UserRepository userRepository;

    @Autowired
    private PasswordEncoder passwordEncoder;

    private final SecureRandom secureRandom = new SecureRandom();

    public Owner getCurrentOwner() {
        User currentUser = authService.getCurrentUser();
        if (!(currentUser instanceof Owner)) {
            throw new RuntimeException("Accès réservé au propriétaire");
        }
        return (Owner) currentUser;
    }

    public List<Store> getStores() {
        return storeRepository.findByOwner(getCurrentOwner());
    }

    public Store getStore(Long id) {
        return storeRepository.findByIdAndOwner(id, getCurrentOwner())
                .orElseThrow(() -> new RuntimeException("Magasin introuvable"));
    }

    @Transactional
    public Store createStore(StoreRequest request) {
        Store store = new Store();
        store.setOwner(getCurrentOwner());
        fillStore(store, request);
        return storeRepository.save(store);
    }

    @Transactional
    public Store updateStore(Long id, StoreRequest request) {
        Store store = getStore(id);
        fillStore(store, request);
        return storeRepository.save(store);
    }

    @Transactional
    public void deleteStore(Long id) {
        Store store = getStore(id);
        storeRepository.delete(store);
    }

    public List<Repairer> getRepairers() {
        return repairerRepository.findByOwner(getCurrentOwner());
    }

    @Transactional
    public RepairerCreationResult createRepairer(RepairerRequest request) {
        if (userRepository.existsByUsername(request.getUsername())) {
            throw new RuntimeException("Ce nom d'utilisateur est déjà pris");
        }
        if (userRepository.existsByEmail(request.getEmail())) {
            throw new RuntimeException("Cet email est déjà utilisé");
        }

        // Validate store assignment and enforce maxRepairers limit
        Store store = storeRepository.findByIdAndOwner(request.getStoreId(), getCurrentOwner())
                .orElseThrow(() -> new RuntimeException("Magasin invalide"));
        if (store.getRepairers() != null && store.getRepairers().size() >= store.getMaxRepairers()) {
            throw new RuntimeException("Le nombre maximum de réparateurs pour ce magasin est atteint");
        }
        String generatedPassword = generatePassword();

        Repairer repairer = new Repairer();
        repairer.setOwner(getCurrentOwner());
        repairer.setStore(store);
        repairer.setUsername(request.getUsername());
        repairer.setEmail(request.getEmail());
        repairer.setPassword(passwordEncoder.encode(generatedPassword));
        repairer.setMustChangePassword(true);
        repairer.setFirstName(request.getFirstName());
        repairer.setLastName(request.getLastName());
        repairer.setPhoneNumber(request.getPhoneNumber());
        repairer.setAddress(request.getAddress());
        repairer.setSpecialization(request.getSpecialization());
        repairer.setExperienceYears(request.getExperienceYears());
        repairer.setHourlyRate(request.getHourlyRate());
        repairer.setSkills(request.getSkills());
        repairer.setCertification(request.getCertification());

        return new RepairerCreationResult(repairerRepository.save(repairer), generatedPassword);
    }

    public BigDecimal getTotalGain() {
        return operationRepository.sumGainByOwner(getCurrentOwner());
    }

    public Map<Store, BigDecimal> getStoreGains() {
        Map<Store, BigDecimal> gains = new LinkedHashMap<>();
        for (Store store : getStores()) {
            gains.put(store, operationRepository.sumGainByStore(store));
        }
        return gains;
    }

    public Map<Repairer, BigDecimal> getRepairerGains() {
        Map<Repairer, BigDecimal> gains = new LinkedHashMap<>();
        for (Repairer repairer : getRepairers()) {
            gains.put(repairer, operationRepository.sumGainByRepairer(repairer));
        }
        return gains;
    }

    private void fillStore(Store store, StoreRequest request) {
        store.setName(request.getName());
        store.setAddress(request.getAddress());
        store.setPhoneNumber(request.getPhoneNumber());
        store.setCity(request.getCity());
        store.setActive(request.getActive() == null || request.getActive());
        store.setMaxRepairers(request.getMaxRepairers());
    }

    private String generatePassword() {
        StringBuilder password = new StringBuilder();
        for (int i = 0; i < 10; i++) {
            int index = secureRandom.nextInt(PASSWORD_CHARS.length());
            password.append(PASSWORD_CHARS.charAt(index));
        }
        return password.toString();
    }
}
