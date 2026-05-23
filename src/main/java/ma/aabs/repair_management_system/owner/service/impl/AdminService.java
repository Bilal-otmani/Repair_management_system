package ma.aabs.repair_management_system.owner.service.impl;

import ma.aabs.repair_management_system.auth.service.impl.FileStorageService;
import ma.aabs.repair_management_system.owner.service.dto.AdminOwnerRequest;
import ma.aabs.repair_management_system.owner.dao.entities.Owner;
import ma.aabs.repair_management_system.auth.dao.entities.UserRole;
import ma.aabs.repair_management_system.auth.dao.entities.UserStatus;
import ma.aabs.repair_management_system.owner.dao.repo.OwnerRepository;
import ma.aabs.repair_management_system.auth.dao.repo.UserRepository;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.StringUtils;

import java.util.List;

@Service("ownerAdminService")
public class AdminService {

    private final OwnerRepository ownerRepository;
    private final UserRepository userRepository;
    private final PasswordEncoder passwordEncoder;
    private final FileStorageService fileStorageService;

    public AdminService(OwnerRepository ownerRepository,
                        UserRepository userRepository,
                        PasswordEncoder passwordEncoder,
                        FileStorageService fileStorageService) {
        this.ownerRepository = ownerRepository;
        this.userRepository = userRepository;
        this.passwordEncoder = passwordEncoder;
        this.fileStorageService = fileStorageService;
    }

    public List<Owner> getOwners() {
        return ownerRepository.findAll();
    }

    public Owner getOwner(Long id) {
        return ownerRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Owner introuvable"));
    }

    @Transactional
    public Owner createOwner(AdminOwnerRequest request) {
        validateRequiredOwnerFields(request, true);
        validateUniqueFields(request, null);

        Owner owner = new Owner();
        fillOwner(owner, request);
        owner.setPassword(passwordEncoder.encode(request.getPassword()));
        owner.setRole(UserRole.OWNER);
        owner.setStatus(UserStatus.ACTIVE);
        owner.setEnabled(true);
        owner.setAccountNonExpired(true);
        owner.setAccountNonLocked(true);
        owner.setCredentialsNonExpired(true);
        
        if (request.getProfileImageFile() != null && !request.getProfileImageFile().isEmpty()) {
            owner.setProfileImage(fileStorageService.storeProfileImage(request.getProfileImageFile()));
        }

        return ownerRepository.save(owner);
    }

    @Transactional
    public Owner updateOwner(Long id, AdminOwnerRequest request) {
        Owner owner = getOwner(id);
        validateRequiredOwnerFields(request, false);
        validateUniqueFields(request, owner.getId());

        fillOwner(owner, request);

        if (StringUtils.hasText(request.getPassword())) {
            if (!request.getPassword().equals(request.getConfirmPassword())) {
                throw new RuntimeException("Le mot de passe et la confirmation ne correspondent pas");
            }
            if (request.getPassword().length() < 6) {
                throw new RuntimeException("Le mot de passe doit contenir au moins 6 caractères");
            }
            owner.setPassword(passwordEncoder.encode(request.getPassword()));
        }
        
        if (request.getProfileImageFile() != null && !request.getProfileImageFile().isEmpty()) {
            owner.setProfileImage(fileStorageService.storeProfileImage(request.getProfileImageFile()));
        }

        return ownerRepository.save(owner);
    }

    @Transactional
    public void deleteOwner(Long id) {
        Owner owner = getOwner(id);
        ownerRepository.delete(owner);
    }

    @Transactional
    public void blockOwner(Long id) {
        Owner owner = getOwner(id);
        owner.setStatus(UserStatus.BLOCKED);
        owner.setEnabled(false);
        owner.setAccountNonLocked(false);
        ownerRepository.save(owner);
    }

    @Transactional
    public void unblockOwner(Long id) {
        Owner owner = getOwner(id);
        owner.setStatus(UserStatus.ACTIVE);
        owner.setEnabled(true);
        owner.setAccountNonLocked(true);
        ownerRepository.save(owner);
    }

    private void fillOwner(Owner owner, AdminOwnerRequest request) {
        owner.setUsername(request.getUsername());
        owner.setEmail(request.getEmail());
        owner.setFirstName(request.getFirstName());
        owner.setLastName(request.getLastName());
        owner.setPhoneNumber(request.getPhoneNumber());
        owner.setAddress(request.getAddress());
        owner.setCompanyName(request.getCompanyName());
        owner.setTaxNumber(request.getTaxNumber());
        owner.setBusinessLicense(request.getBusinessLicense());
        owner.setWebsite(request.getWebsite());
        owner.setCompanyDescription(request.getCompanyDescription());
    }

    private void validateRequiredOwnerFields(AdminOwnerRequest request, boolean passwordRequired) {
        if (!StringUtils.hasText(request.getUsername())) {
            throw new RuntimeException("Le nom d'utilisateur est requis");
        }
        if (!StringUtils.hasText(request.getEmail())) {
            throw new RuntimeException("L'email est requis");
        }
        if (!StringUtils.hasText(request.getFirstName())) {
            throw new RuntimeException("Le prénom est requis");
        }
        if (!StringUtils.hasText(request.getLastName())) {
            throw new RuntimeException("Le nom est requis");
        }
        if (passwordRequired) {
            if (!StringUtils.hasText(request.getPassword())) {
                throw new RuntimeException("Le mot de passe est requis");
            }
            if (!request.getPassword().equals(request.getConfirmPassword())) {
                throw new RuntimeException("Le mot de passe et la confirmation ne correspondent pas");
            }
            if (request.getPassword().length() < 6) {
                throw new RuntimeException("Le mot de passe doit contenir au moins 6 caractères");
            }
        }
    }

    private void validateUniqueFields(AdminOwnerRequest request, Long currentOwnerId) {
        userRepository.findByUsername(request.getUsername())
                .filter(existing -> currentOwnerId == null || !existing.getId().equals(currentOwnerId))
                .ifPresent(existing -> {
                    throw new RuntimeException("Ce nom d'utilisateur est déjà pris");
                });

        userRepository.findByEmail(request.getEmail())
                .filter(existing -> currentOwnerId == null || !existing.getId().equals(currentOwnerId))
                .ifPresent(existing -> {
                    throw new RuntimeException("Cet email est déjà utilisé");
                });

        if (StringUtils.hasText(request.getTaxNumber())) {
            ownerRepository.findByTaxNumber(request.getTaxNumber())
                    .filter(existing -> currentOwnerId == null || !existing.getId().equals(currentOwnerId))
                    .ifPresent(existing -> {
                        throw new RuntimeException("Ce numéro fiscal est déjà utilisé");
                    });
        }
    }
}
