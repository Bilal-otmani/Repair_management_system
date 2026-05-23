package ma.aabs.repair_management_system.owner.service.impl;

import ma.aabs.repair_management_system.auth.service.impl.AuthService;
import ma.aabs.repair_management_system.auth.service.impl.FileStorageService;
import ma.aabs.repair_management_system.repairer.service.dto.RepairerCreationResult;
import ma.aabs.repair_management_system.repairer.service.dto.RepairerRequest;
import ma.aabs.repair_management_system.owner.service.dto.StoreRequest;
import ma.aabs.repair_management_system.owner.dao.entities.Owner;
import ma.aabs.repair_management_system.repairer.dao.entities.Repairer;
import ma.aabs.repair_management_system.owner.dao.entities.Store;
import ma.aabs.repair_management_system.auth.dao.entities.User;
import ma.aabs.repair_management_system.auth.dao.entities.UserStatus;
import ma.aabs.repair_management_system.repairer.dao.repo.RepairOperationRepository;
import ma.aabs.repair_management_system.repairer.dao.repo.RepairerRepository;
import ma.aabs.repair_management_system.owner.dao.repo.StoreRepository;
import ma.aabs.repair_management_system.auth.dao.repo.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.security.SecureRandom;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;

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

    @Autowired
    private FileStorageService fileStorageService;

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
        if (store.getRepairers() != null) {
            store.getRepairers().forEach(repairer -> {
                if (repairer.getStores() != null) {
                    repairer.getStores().removeIf(assignedStore -> Objects.equals(assignedStore.getId(), store.getId()));
                }
            });
        }
        storeRepository.delete(store);
    }

    public List<Repairer> getRepairers() {
        return repairerRepository.findByOwner(getCurrentOwner());
    }

    public Repairer getRepairer(Long id) {
        return repairerRepository.findByIdAndOwner(id, getCurrentOwner())
                .orElseThrow(() -> new RuntimeException("Réparateur introuvable"));
    }

    @Transactional
    public RepairerCreationResult createRepairer(RepairerRequest request) {
        if (userRepository.existsByUsername(request.getUsername())) {
            throw new RuntimeException("Ce nom d'utilisateur est déjà pris");
        }
        if (userRepository.existsByEmail(request.getEmail())) {
            throw new RuntimeException("Cet email est déjà utilisé");
        }

        List<Store> stores = getSelectedStores(request.getStoreIds());
        stores.forEach(store -> validateStoreCapacity(store, null));
        String generatedPassword = generatePassword();

        Repairer repairer = new Repairer();
        repairer.setOwner(getCurrentOwner());
        repairer.getStores().clear();
        repairer.getStores().addAll(stores);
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
        
        if (request.getProfileImageFile() != null && !request.getProfileImageFile().isEmpty()) {
            repairer.setProfileImage(fileStorageService.storeProfileImage(request.getProfileImageFile()));
        }

        return new RepairerCreationResult(repairerRepository.save(repairer), generatedPassword);
    }

    @Transactional
    public Repairer updateRepairer(Long id, RepairerRequest request) {
        Repairer repairer = getRepairer(id);

        userRepository.findByUsername(request.getUsername())
                .filter(existing -> !existing.getId().equals(repairer.getId()))
                .ifPresent(existing -> {
                    throw new RuntimeException("Ce nom d'utilisateur est déjà pris");
                });
        userRepository.findByEmail(request.getEmail())
                .filter(existing -> !existing.getId().equals(repairer.getId()))
                .ifPresent(existing -> {
                    throw new RuntimeException("Cet email est déjà utilisé");
                });

        List<Store> stores = getSelectedStores(request.getStoreIds());
        stores.forEach(store -> validateStoreCapacity(store, repairer.getId()));

        repairer.getStores().clear();
        repairer.getStores().addAll(stores);
        fillRepairer(repairer, request);
        
        if (request.getProfileImageFile() != null && !request.getProfileImageFile().isEmpty()) {
            repairer.setProfileImage(fileStorageService.storeProfileImage(request.getProfileImageFile()));
        }
        
        return repairerRepository.save(repairer);
    }

    @Transactional
    public void blockRepairer(Long id) {
        Repairer repairer = getRepairer(id);
        repairer.setStatus(UserStatus.BLOCKED);
        repairer.setEnabled(false);
        repairer.setAccountNonLocked(false);
        repairerRepository.save(repairer);
    }

    @Transactional
    public void unblockRepairer(Long id) {
        Repairer repairer = getRepairer(id);
        repairer.setStatus(UserStatus.ACTIVE);
        repairer.setEnabled(true);
        repairer.setAccountNonLocked(true);
        repairerRepository.save(repairer);
    }

    @Transactional
    public void deleteRepairer(Long id) {
        Repairer repairer = getRepairer(id);
        if (repairer.getStores() != null) {
            repairer.getStores().clear();
        }
        repairerRepository.delete(repairer);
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

    private void fillRepairer(Repairer repairer, RepairerRequest request) {
        repairer.setUsername(request.getUsername());
        repairer.setEmail(request.getEmail());
        repairer.setFirstName(request.getFirstName());
        repairer.setLastName(request.getLastName());
        repairer.setPhoneNumber(request.getPhoneNumber());
        repairer.setAddress(request.getAddress());
        repairer.setSpecialization(request.getSpecialization());
        repairer.setExperienceYears(request.getExperienceYears());
        repairer.setHourlyRate(request.getHourlyRate());
        repairer.setSkills(request.getSkills());
        repairer.setCertification(request.getCertification());
    }

    private void validateStoreCapacity(Store store, Long ignoredRepairerId) {
        if (store.getMaxRepairers() == null) {
            return;
        }

        long assignedRepairers = store.getRepairers() == null ? 0 : store.getRepairers().stream()
                .filter(repairer -> ignoredRepairerId == null || !Objects.equals(repairer.getId(), ignoredRepairerId))
                .count();

        if (assignedRepairers >= store.getMaxRepairers()) {
            throw new RuntimeException("Le nombre maximum de réparateurs pour ce magasin est atteint");
        }
    }

    private List<Store> getSelectedStores(List<Long> storeIds) {
        if (storeIds == null || storeIds.isEmpty()) {
            throw new RuntimeException("Au moins un magasin doit être sélectionné");
        }

        return storeIds.stream()
                .filter(Objects::nonNull)
                .distinct()
                .map(storeId -> storeRepository.findByIdAndOwner(storeId, getCurrentOwner())
                        .orElseThrow(() -> new RuntimeException("Magasin invalide")))
                .collect(java.util.stream.Collectors.toCollection(ArrayList::new));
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
