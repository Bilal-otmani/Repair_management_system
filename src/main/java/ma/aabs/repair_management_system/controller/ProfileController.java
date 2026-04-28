package ma.aabs.repair_management_system.controller;

import jakarta.validation.Valid;
import ma.aabs.repair_management_system.dto.ChangePasswordRequest;
import ma.aabs.repair_management_system.dto.UpdateProfileRequest;
import ma.aabs.repair_management_system.entity.User;
import ma.aabs.repair_management_system.service.AuthService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
public class ProfileController {

    @Autowired
    private AuthService authService;

    @GetMapping("/profile")
    public String showProfile(Model model) {
        try {
            User currentUser = authService.getCurrentUser();
            model.addAttribute("user", currentUser);
            model.addAttribute("updateProfileRequest", new UpdateProfileRequest());
            model.addAttribute("changePasswordRequest", new ChangePasswordRequest());
            return "auth/profile";
        } catch (Exception e) {
            return "redirect:/login";
        }
    }

    @PostMapping("/profile/update")
    public String updateProfile(@Valid @ModelAttribute("updateProfileRequest") UpdateProfileRequest updateRequest,
                                BindingResult result,
                                RedirectAttributes redirectAttributes) {
        if (result.hasErrors()) {
            redirectAttributes.addFlashAttribute("error", "Validation error");
            return "redirect:/profile";
        }

        try {
            authService.updateProfile(updateRequest);
            redirectAttributes.addFlashAttribute("success", "Profile updated successfully!");
        } catch (RuntimeException e) {
            redirectAttributes.addFlashAttribute("error", e.getMessage());
        }

        return "redirect:/profile";
    }

    @PostMapping("/profile/change-password")
    public String changePassword(@Valid @ModelAttribute("changePasswordRequest") ChangePasswordRequest passwordRequest,
                                 BindingResult result,
                                 RedirectAttributes redirectAttributes) {
        if (result.hasErrors()) {
            redirectAttributes.addFlashAttribute("passwordError", "Validation error");
            return "redirect:/profile";
        }

        try {
            authService.changePassword(passwordRequest);
            redirectAttributes.addFlashAttribute("success", "Password changed successfully!");
        } catch (RuntimeException e) {
            redirectAttributes.addFlashAttribute("passwordError", e.getMessage());
        }

        return "redirect:/profile";
    }
}