package ma.aabs.repair_management_system.service;

import ma.aabs.repair_management_system.entity.User;
import ma.aabs.repair_management_system.exception.BusinessException;
import ma.aabs.repair_management_system.repository.UserRepository;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.core.io.Resource;
import org.springframework.core.io.UrlResource;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.StringUtils;
import org.springframework.web.multipart.MultipartFile;

import java.io.IOException;
import java.net.MalformedURLException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;
import java.util.Set;
import java.util.UUID;

@Service
public class AvatarService {

    private static final Set<String> ALLOWED_CONTENT_TYPES = Set.of(
            "image/jpeg",
            "image/jpg",
            "image/png",
            "image/webp"
    );

    private static final long MAX_FILE_SIZE = 5 * 1024 * 1024; // 5MB

    private final AuthService authService;
    private final UserRepository userRepository;
    private final Path avatarStoragePath;

    public AvatarService(@Value("${file.upload-dir:uploads/profile-images}") String uploadDir,
                         AuthService authService,
                         UserRepository userRepository) {
        this.authService = authService;
        this.userRepository = userRepository;
        this.avatarStoragePath = Paths.get(uploadDir).toAbsolutePath().normalize();

        try {
            Files.createDirectories(this.avatarStoragePath);
        } catch (IOException e) {
            throw new BusinessException("Impossible d'initialiser le dossier de stockage des avatars", e);
        }
    }

    @Transactional
    public String uploadCurrentUserAvatar(MultipartFile file) {
        validateFile(file);

        User currentUser = authService.getCurrentUser();
        deleteAvatarIfExists(currentUser.getAvatar());

        String storedFilename = buildStoredFilename(file.getOriginalFilename());
        Path targetPath = avatarStoragePath.resolve(storedFilename);

        try {
            Files.copy(file.getInputStream(), targetPath, StandardCopyOption.REPLACE_EXISTING);
        } catch (IOException e) {
            throw new BusinessException("Erreur lors du stockage de l'avatar", e);
        }

        currentUser.setAvatar(storedFilename);
        userRepository.save(currentUser);

        return storedFilename;
    }

    @Transactional
    public void deleteCurrentUserAvatar() {
        User currentUser = authService.getCurrentUser();
        deleteAvatarIfExists(currentUser.getAvatar());
        currentUser.setAvatar(null);
        userRepository.save(currentUser);
    }

    public Resource loadCurrentUserAvatar(String filename) {
        User currentUser = authService.getCurrentUser();
        if (currentUser.getAvatar() == null || !currentUser.getAvatar().equals(filename)) {
            throw new BusinessException("Avatar non autorisé");
        }

        try {
            Path filePath = avatarStoragePath.resolve(filename).normalize();
            Resource resource = new UrlResource(filePath.toUri());
            if (!resource.exists() || !resource.isReadable()) {
                throw new BusinessException("Avatar introuvable");
            }
            return resource;
        } catch (MalformedURLException e) {
            throw new BusinessException("Impossible de lire l'avatar", e);
        }
    }

    private void validateFile(MultipartFile file) {
        if (file == null || file.isEmpty()) {
            throw new BusinessException("Veuillez sélectionner une image");
        }

        if (file.getSize() > MAX_FILE_SIZE) {
            throw new BusinessException("La taille maximale autorisée est 5MB");
        }

        String contentType = file.getContentType();
        if (contentType == null || !ALLOWED_CONTENT_TYPES.contains(contentType.toLowerCase())) {
            throw new BusinessException("Format invalide. Utilisez JPG, PNG ou WEBP");
        }
    }

    private String buildStoredFilename(String originalFilename) {
        String extension = StringUtils.getFilenameExtension(originalFilename);
        String safeExtension = (extension == null || extension.isBlank()) ? "png" : extension.toLowerCase();
        return UUID.randomUUID() + "." + safeExtension;
    }

    private void deleteAvatarIfExists(String avatarFilename) {
        if (avatarFilename == null || avatarFilename.isBlank()) {
            return;
        }

        try {
            Files.deleteIfExists(avatarStoragePath.resolve(avatarFilename));
        } catch (IOException e) {
            throw new BusinessException("Erreur lors de la suppression de l'ancien avatar", e);
        }
    }
}
