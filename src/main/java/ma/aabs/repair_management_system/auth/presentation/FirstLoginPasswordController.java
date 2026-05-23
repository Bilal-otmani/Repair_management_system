package ma.aabs.repair_management_system.auth.presentation;

import jakarta.validation.Valid;
import ma.aabs.repair_management_system.auth.service.dto.ChangePasswordRequest;
import ma.aabs.repair_management_system.auth.dao.entities.User;
import ma.aabs.repair_management_system.auth.dao.entities.UserRole;
import ma.aabs.repair_management_system.auth.service.impl.AuthService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
@RequestMapping("/first-login")
public class FirstLoginPasswordController {

    private final AuthService authService;

    public FirstLoginPasswordController(AuthService authService) {
        this.authService = authService;
    }

    @GetMapping("/change-password")
    public String showChangePasswordPage(Model model) {
        User currentUser = authService.getCurrentUser();
        if (currentUser.getRole() != UserRole.REPARATOR || !currentUser.isMustChangePassword()) {
            return "redirect:/dashboard";
        }

        if (!model.containsAttribute("changePasswordRequest")) {
            model.addAttribute("changePasswordRequest", new ChangePasswordRequest());
        }
        model.addAttribute("user", currentUser);
        return "auth/first-login-change-password";
    }

    @PostMapping("/change-password")
    public String changePassword(@Valid @ModelAttribute("changePasswordRequest") ChangePasswordRequest passwordRequest,
                                 BindingResult result,
                                 RedirectAttributes redirectAttributes) {
        User currentUser = authService.getCurrentUser();
        if (currentUser.getRole() != UserRole.REPARATOR || !currentUser.isMustChangePassword()) {
            return "redirect:/dashboard";
        }

        if (result.hasErrors()) {
            redirectAttributes.addFlashAttribute("passwordError", "Veuillez remplir correctement tous les champs");
            return "redirect:/first-login/change-password";
        }

        try {
            authService.changePassword(passwordRequest, currentUser.getId());
            redirectAttributes.addFlashAttribute("success", "Mot de passe changé avec succès. Bienvenue !");
            return "redirect:/dashboard";
        } catch (RuntimeException e) {
            redirectAttributes.addFlashAttribute("passwordError", e.getMessage());
            return "redirect:/first-login/change-password";
        }
    }
}
