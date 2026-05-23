package ma.aabs.repair_management_system.admin.presentation;

import lombok.RequiredArgsConstructor;
import ma.aabs.repair_management_system.admin.service.impl.SettingsService;
import ma.aabs.repair_management_system.auth.dao.entities.UserRole;
import ma.aabs.repair_management_system.auth.dao.entities.UserStatus;
import ma.aabs.repair_management_system.auth.dao.repo.UserRepository;
import ma.aabs.repair_management_system.owner.dao.entities.Owner;
import ma.aabs.repair_management_system.owner.dao.repo.OwnerRepository;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
@RequestMapping("/admin")
@RequiredArgsConstructor
public class AdminDashboardController {

    private final ma.aabs.repair_management_system.owner.service.impl.AdminService ownerAdminService;
    private final SettingsService settingsService;
    private final ma.aabs.repair_management_system.admin.service.impl.AdminService adminService;

    @GetMapping({"", "/dashboard"})
    public String dashboard(Model model) {
        model.addAttribute("owners", ownerAdminService.getOwners());
        model.addAttribute("appSettings", settingsService.getSettings());
        model.addAttribute("serverInfo", adminService.getServerInfo());
        model.addAttribute("ownerRequest", new ma.aabs.repair_management_system.owner.service.dto.AdminOwnerRequest());
        return "dashboard/admin/dashboard";
    }

    @PostMapping("/settings/update")
    public String updateSettings(@RequestParam("appTitle") String appTitle,
                                 @RequestParam(value = "appLogoFile", required = false) MultipartFile appLogoFile,
                                 RedirectAttributes ra) {
        settingsService.updateSettings(appTitle, appLogoFile);
        ra.addFlashAttribute("success", "Paramètres mis à jour avec succès");
        return "redirect:/admin/dashboard";
    }

    @PostMapping("/owners/add")
    public String addOwner(@ModelAttribute("ownerRequest") ma.aabs.repair_management_system.owner.service.dto.AdminOwnerRequest ownerRequest,
                           RedirectAttributes ra) {
        try {
            // Ensure passwords match for the service validation
            ownerRequest.setConfirmPassword(ownerRequest.getPassword());
            ownerAdminService.createOwner(ownerRequest);
            ra.addFlashAttribute("success", "Propriétaire ajouté avec succès");
        } catch (Exception e) {
            ra.addFlashAttribute("error", e.getMessage());
        }
        return "redirect:/admin/dashboard";
    }

    @PostMapping("/owners/{id}/delete")
    public String deleteOwner(@PathVariable Long id, RedirectAttributes ra) {
        try {
            ownerAdminService.deleteOwner(id);
            ra.addFlashAttribute("success", "Propriétaire supprimé avec succès");
        } catch (Exception e) {
            ra.addFlashAttribute("error", e.getMessage());
        }
        return "redirect:/admin/dashboard";
    }
}
