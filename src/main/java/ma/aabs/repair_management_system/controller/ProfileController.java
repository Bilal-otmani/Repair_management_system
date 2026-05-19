package ma.aabs.repair_management_system.controller;

import jakarta.validation.Valid;
import ma.aabs.repair_management_system.dto.ChangePasswordRequest;
import ma.aabs.repair_management_system.dto.UpdateProfileRequest;
import ma.aabs.repair_management_system.entity.Owner;
import ma.aabs.repair_management_system.entity.Repairer;
import ma.aabs.repair_management_system.entity.User;
import ma.aabs.repair_management_system.service.AvatarService;
import ma.aabs.repair_management_system.service.AuthService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.core.io.Resource;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.nio.file.Files;
import java.nio.file.Path;

@Controller
@RequestMapping("/profile")
public class ProfileController {

    @Autowired
    private AuthService authService;

    @Autowired
    private AvatarService avatarService;

    @GetMapping
    public String showProfile(Model model) {
        try {
            Authentication auth = SecurityContextHolder.getContext().getAuthentication();
            assert auth != null;
            String username = auth.getName();

            User currentUser = authService.getUserByUsername(username);
            model.addAttribute("user", currentUser);
            model.addAttribute("updateProfileRequest", new UpdateProfileRequest());
            model.addAttribute("changePasswordRequest", new ChangePasswordRequest());

            // Passer les objets spécifiques selon le type
            if (currentUser instanceof Owner) {
                model.addAttribute("owner", (Owner) currentUser);
            } else if (currentUser instanceof Repairer) {
                model.addAttribute("repairer", (Repairer) currentUser);
            }

            return "auth/profile";
        } catch (Exception e) {
            return "redirect:/login";
        }
    }

    @PostMapping("/update")
    public String updateProfile(@Valid @ModelAttribute("updateProfileRequest") UpdateProfileRequest updateRequest,
                                BindingResult result,
                                RedirectAttributes redirectAttributes) {
        if (result.hasErrors()) {
            redirectAttributes.addFlashAttribute("error", "Erreur de validation");
            return "redirect:/profile";
        }

        try {
            authService.updateProfileUnified(updateRequest);
            redirectAttributes.addFlashAttribute("success", "Profil mis à jour avec succès!");
        } catch (RuntimeException e) {
            redirectAttributes.addFlashAttribute("error", e.getMessage());
        }

        return "redirect:/profile";
    }

    @PostMapping("/avatar/upload")
    public String uploadAvatar(@RequestParam("avatar") MultipartFile avatar,
                               RedirectAttributes redirectAttributes) {
        try {
            avatarService.uploadCurrentUserAvatar(avatar);
            redirectAttributes.addFlashAttribute("success", "Avatar mis à jour avec succès!");
        } catch (RuntimeException e) {
            redirectAttributes.addFlashAttribute("error", e.getMessage());
        }
        return "redirect:/profile";
    }

    @PostMapping("/avatar/delete")
    public String deleteAvatar(RedirectAttributes redirectAttributes) {
        try {
            avatarService.deleteCurrentUserAvatar();
            redirectAttributes.addFlashAttribute("success", "Avatar supprimé avec succès!");
        } catch (RuntimeException e) {
            redirectAttributes.addFlashAttribute("error", e.getMessage());
        }
        return "redirect:/profile";
    }

    @GetMapping("/avatar/{filename:.+}")
    public ResponseEntity<Resource> getAvatar(@PathVariable String filename) {
        Resource resource = avatarService.loadCurrentUserAvatar(filename);

        String contentType = MediaType.APPLICATION_OCTET_STREAM_VALUE;
        try {
            contentType = Files.probeContentType(Path.of(resource.getFile().getAbsolutePath()));
        } catch (Exception ignored) {
        }

        return ResponseEntity.ok()
                .header(HttpHeaders.CACHE_CONTROL, "no-cache, no-store, must-revalidate")
                .contentType(MediaType.parseMediaType(contentType != null ? contentType : MediaType.APPLICATION_OCTET_STREAM_VALUE))
                .body(resource);
    }

    @PostMapping("/change-password")
    public String changePassword(@Valid @ModelAttribute("changePasswordRequest") ChangePasswordRequest passwordRequest,
                                 BindingResult result,
                                 RedirectAttributes redirectAttributes) {
        if (result.hasErrors()) {
            redirectAttributes.addFlashAttribute("passwordError", "Erreur de validation");
            return "redirect:/profile";
        }

        try {
            authService.changeCurrentUserPassword(passwordRequest);
            redirectAttributes.addFlashAttribute("success", "Mot de passe changé avec succès!");
        } catch (RuntimeException e) {
            redirectAttributes.addFlashAttribute("passwordError", e.getMessage());
        }

        return "redirect:/profile";
    }
}