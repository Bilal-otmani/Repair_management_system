package ma.aabs.repair_management_system.admin.service.impl;

import lombok.RequiredArgsConstructor;
import ma.aabs.repair_management_system.admin.dao.entities.AppSettings;
import ma.aabs.repair_management_system.admin.dao.repo.AppSettingsRepository;
import ma.aabs.repair_management_system.auth.service.impl.FileStorageService;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.multipart.MultipartFile;

@Service
@RequiredArgsConstructor
public class SettingsService {

    private final AppSettingsRepository settingsRepository;
    private final FileStorageService fileStorageService;

    public AppSettings getSettings() {
        return settingsRepository.findById("GLOBAL_SETTINGS")
                .orElse(AppSettings.builder()
                        .id("GLOBAL_SETTINGS")
                        .appTitle("REPMAN")
                        .appLogo("logo.png")
                        .build());
    }

    @Transactional
    public void updateSettings(String title, MultipartFile logo) {
        AppSettings settings = getSettings();
        settings.setAppTitle(title);
        
        if (logo != null && !logo.isEmpty()) {
            String logoPath = fileStorageService.storeProfileImage(logo); // Reuse storage service
            settings.setAppLogo(logoPath);
        }
        
        settingsRepository.save(settings);
    }
}
