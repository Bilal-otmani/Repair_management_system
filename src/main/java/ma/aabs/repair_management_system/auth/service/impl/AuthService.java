package ma.aabs.repair_management_system.auth.service.impl;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lombok.RequiredArgsConstructor;
import ma.aabs.repair_management_system.auth.exception.AccountDisabledException;
import ma.aabs.repair_management_system.auth.exception.InvalidCredentialsException;
import ma.aabs.repair_management_system.auth.exception.TokenExpiredException;
import ma.aabs.repair_management_system.auth.exception.UserNotFoundException;
import ma.aabs.repair_management_system.auth.service.dto.LoginRequest;
import ma.aabs.repair_management_system.auth.service.dto.RegisterRequest;
import ma.aabs.repair_management_system.auth.service.dto.UpdateProfileRequest;
import ma.aabs.repair_management_system.auth.service.dto.ChangePasswordRequest;
import ma.aabs.repair_management_system.auth.dao.entities.User;
import ma.aabs.repair_management_system.auth.dao.entities.UserStatus;
import ma.aabs.repair_management_system.auth.dao.entities.UserRole;
import ma.aabs.repair_management_system.owner.dao.entities.Owner;
import ma.aabs.repair_management_system.repairer.dao.entities.Repairer;
import ma.aabs.repair_management_system.auth.dao.repo.UserRepository;
import org.apache.commons.lang3.RandomStringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.mail.SimpleMailMessage;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.security.web.authentication.logout.SecurityContextLogoutHandler;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;

@Service
@RequiredArgsConstructor
public class AuthService {

    private final UserRepository userRepository;
    private final PasswordEncoder passwordEncoder;
    private final FileStorageService fileStorageService;
    private final JavaMailSender mailSender;
    @Value("${app.base.url}")
    private String baseUrl;

    private static final int TOKEN_EXPIRY_MINUTES = 30;
    private static final int TOKEN_LENGTH = 32;

    public User getUserByUsername(String username) {
        return userRepository.findByUsername(username)
                .orElseThrow(() -> new UserNotFoundException("Utilisateur non trouvé"));
    }
    public User authenticateUserSession(LoginRequest loginRequest) {
        String usernameOrEmail = loginRequest.getUsernameOrEmail();

        User user = userRepository.findByUsername(usernameOrEmail)
                .orElseGet(() -> userRepository.findByEmail(usernameOrEmail)
                        .orElseThrow(() -> new UserNotFoundException("User not found")));

        if (!passwordEncoder.matches(loginRequest.getPassword(), user.getPassword())) {
            throw new InvalidCredentialsException("Invalid password");
        }

        if (!user.isEnabled()) {
            throw new AccountDisabledException("Account is disabled");
        }

        userRepository.updateLastLogin(user.getId(), LocalDateTime.now());
        return user;
    }

    public User getCurrentUser() {
        Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
        if (authentication == null || !authentication.isAuthenticated()) {
            throw new UserNotFoundException("No authenticated user found");
        }

        String username = authentication.getName();
        return userRepository.findByUsername(username)
                .orElseThrow(() -> new UserNotFoundException("User not found"));
    }

    // Overloaded method for session-based approach
    @Transactional
    public User updateProfileUnified(UpdateProfileRequest request) {
        User currentUser = getCurrentUser();

        // Mettre à jour les champs communs
        if (request.getFirstName() != null && !request.getFirstName().isEmpty()) {
            currentUser.setFirstName(request.getFirstName());
        }

        if (request.getLastName() != null && !request.getLastName().isEmpty()) {
            currentUser.setLastName(request.getLastName());
        }

        if (request.getPhoneNumber() != null) {
            currentUser.setPhoneNumber(request.getPhoneNumber());
        }

        if (request.getAddress() != null) {
            currentUser.setAddress(request.getAddress());
        }
        
        if (request.getProfileImageFile() != null && !request.getProfileImageFile().isEmpty()) {
            currentUser.setProfileImage(fileStorageService.storeProfileImage(request.getProfileImageFile()));
        }

        // Mettre à jour les champs spécifiques selon le type d'utilisateur
        if (currentUser instanceof Owner) {
            Owner owner = (Owner) currentUser;

            if (request.getCompanyName() != null) {
                owner.setCompanyName(request.getCompanyName());
            }
            if (request.getTaxNumber() != null) {
                owner.setTaxNumber(request.getTaxNumber());
            }
            if (request.getBusinessLicense() != null) {
                owner.setBusinessLicense(request.getBusinessLicense());
            }
            if (request.getWebsite() != null) {
                owner.setWebsite(request.getWebsite());
            }
            if (request.getCompanyDescription() != null) {
                owner.setCompanyDescription(request.getCompanyDescription());
            }

            return userRepository.save(owner);
        }

        else if (currentUser instanceof Repairer) {
            Repairer repairer = (Repairer) currentUser;

            if (request.getSpecialization() != null) {
                repairer.setSpecialization(request.getSpecialization());
            }
            if (request.getExperienceYears() != null) {
                repairer.setExperienceYears(request.getExperienceYears());
            }
            if (request.getHourlyRate() != null) {
                repairer.setHourlyRate(request.getHourlyRate());
            }
            if (request.getAvailable() != null) {
                repairer.setAvailable(request.getAvailable());
            }
            if (request.getSkills() != null) {
                repairer.setSkills(request.getSkills());
            }
            if (request.getCertification() != null) {
                repairer.setCertification(request.getCertification());
            }

            return userRepository.save(repairer);
        }

        return userRepository.save(currentUser);
    }

    // Overloaded method for session-based approach
    @Transactional
    public void changePassword(ChangePasswordRequest passwordRequest, Long userId) {
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new UserNotFoundException("User not found"));

        if (!passwordEncoder.matches(passwordRequest.getCurrentPassword(), user.getPassword())) {
            throw new InvalidCredentialsException("Current password is incorrect!");
        }

        if (!passwordRequest.getNewPassword().equals(passwordRequest.getConfirmPassword())) {
            throw new InvalidCredentialsException("New password and confirm password do not match!");
        }

        if (passwordEncoder.matches(passwordRequest.getNewPassword(), user.getPassword())) {
            throw new InvalidCredentialsException("Le nouveau mot de passe doit être différent du mot de passe actuel");
        }

        user.setPassword(passwordEncoder.encode(passwordRequest.getNewPassword()));
        user.setMustChangePassword(false);
        userRepository.save(user);
    }

    public void logout(HttpServletRequest request, HttpServletResponse response) {
        Authentication auth = SecurityContextHolder.getContext().getAuthentication();
        if (auth != null) {
            new SecurityContextLogoutHandler().logout(request, response, auth);
        }
    }

    @Transactional
    public void sendResetToken(String email) {
        User user = userRepository.findByEmail(email)
                .orElseThrow(() -> new UserNotFoundException("Aucun compte trouvé avec cet email"));

        // Générer un token unique
        String token = generateToken();

        // Enregistrer le token dans la base de données
        user.setResetPasswordToken(token);
        user.setResetPasswordTokenExpiryDate(LocalDateTime.now().plusMinutes(TOKEN_EXPIRY_MINUTES));
        userRepository.save(user);

        // Envoyer l'email
        sendResetEmail(user.getEmail(), token);
    }

    private String generateToken() {
        return RandomStringUtils.randomAlphanumeric(TOKEN_LENGTH);
    }

    private void sendResetEmail(String email, String token) {
        String resetUrl = baseUrl + "/reset-password?token=" + token;

        SimpleMailMessage message = new SimpleMailMessage();
        message.setTo(email);
        message.setSubject("Réinitialisation de votre mot de passe - Repair Management System");
        message.setText(
                "Bonjour,\n\n" +
                        "Vous avez demandé la réinitialisation de votre mot de passe.\n\n" +
                        "Cliquez sur le lien ci-dessous pour réinitialiser votre mot de passe :\n" +
                        resetUrl + "\n\n" +
                        "Ce lien est valable pendant " + TOKEN_EXPIRY_MINUTES + " minutes.\n\n" +
                        "Si vous n'avez pas demandé cette réinitialisation, ignorez cet email.\n\n" +
                        "Cordialement,\n" +
                        "L'équipe Repair Management System"
        );

        mailSender.send(message);
    }

    @Transactional
    public void resetPassword(String token, String newPassword, String confirmPassword) {
        // Vérifier que les mots de passe correspondent
        if (!newPassword.equals(confirmPassword)) {
            throw new InvalidCredentialsException("Les mots de passe ne correspondent pas");
        }

        // Trouver l'utilisateur par token
        User user = userRepository.findByResetPasswordToken(token)
                .orElseThrow(() -> new RuntimeException("Token invalide"));

        // Vérifier si le token est expiré
        if (user.getResetPasswordTokenExpiryDate() == null ||
                user.getResetPasswordTokenExpiryDate().isBefore(LocalDateTime.now())) {
            throw new TokenExpiredException("Le token a expiré");
        }

        // Mettre à jour le mot de passe
        user.setPassword(passwordEncoder.encode(newPassword));
        user.setResetPasswordToken(null);
        user.setResetPasswordTokenExpiryDate(null);
        userRepository.save(user);
    }

    public boolean isValidToken(String token) {
        return userRepository.findByResetPasswordToken(token)
                .map(user -> user.getResetPasswordTokenExpiryDate() != null &&
                        user.getResetPasswordTokenExpiryDate().isAfter(LocalDateTime.now()))
                .orElse(false);
    }

}
