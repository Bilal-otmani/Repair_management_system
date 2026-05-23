package ma.aabs.repair_management_system.owner.presentation;

import ma.aabs.repair_management_system.owner.service.dto.AdminOwnerRequest;
import ma.aabs.repair_management_system.owner.dao.entities.Owner;
import ma.aabs.repair_management_system.owner.service.impl.AdminService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller("ownerAdminController")
@RequestMapping("/admin")
public class AdminController {

    private final AdminService adminService;

    public AdminController(AdminService adminService) {
        this.adminService = adminService;
    }

    @GetMapping("/owners")
    public String owners(Model model) {
        model.addAttribute("owners", adminService.getOwners());
        model.addAttribute("ownerRequest", new AdminOwnerRequest());
        return "dashboard/admin/owners";
    }

    @PostMapping("/owners")
    public String createOwner(@ModelAttribute("ownerRequest") AdminOwnerRequest request,
                              RedirectAttributes redirectAttributes) {
        try {
            adminService.createOwner(request);
            redirectAttributes.addFlashAttribute("success", "Owner créé avec succès");
        } catch (RuntimeException e) {
            redirectAttributes.addFlashAttribute("error", e.getMessage());
        }
        return "redirect:/admin/owners";
    }

    @GetMapping("/owners/{id}/edit")
    public String editOwner(@PathVariable Long id, Model model) {
        Owner owner = adminService.getOwner(id);
        AdminOwnerRequest request = new AdminOwnerRequest();
        request.setUsername(owner.getUsername());
        request.setEmail(owner.getEmail());
        request.setFirstName(owner.getFirstName());
        request.setLastName(owner.getLastName());
        request.setPhoneNumber(owner.getPhoneNumber());
        request.setAddress(owner.getAddress());
        request.setCompanyName(owner.getCompanyName());
        request.setTaxNumber(owner.getTaxNumber());
        request.setBusinessLicense(owner.getBusinessLicense());
        request.setWebsite(owner.getWebsite());
        request.setCompanyDescription(owner.getCompanyDescription());

        model.addAttribute("owner", owner);
        model.addAttribute("ownerRequest", request);
        return "dashboard/admin/owner-form";
    }

    @PostMapping("/owners/{id}/edit")
    public String updateOwner(@PathVariable Long id,
                              @ModelAttribute("ownerRequest") AdminOwnerRequest request,
                              RedirectAttributes redirectAttributes) {
        try {
            adminService.updateOwner(id, request);
            redirectAttributes.addFlashAttribute("success", "Owner modifié avec succès");
            return "redirect:/admin/owners";
        } catch (RuntimeException e) {
            redirectAttributes.addFlashAttribute("error", e.getMessage());
            return "redirect:/admin/owners/" + id + "/edit";
        }
    }

    @PostMapping("/owners/{id}/block")
    public String blockOwner(@PathVariable Long id, RedirectAttributes redirectAttributes) {
        try {
            adminService.blockOwner(id);
            redirectAttributes.addFlashAttribute("success", "Owner bloqué avec succès");
        } catch (RuntimeException e) {
            redirectAttributes.addFlashAttribute("error", e.getMessage());
        }
        return "redirect:/admin/owners";
    }

    @PostMapping("/owners/{id}/unblock")
    public String unblockOwner(@PathVariable Long id, RedirectAttributes redirectAttributes) {
        try {
            adminService.unblockOwner(id);
            redirectAttributes.addFlashAttribute("success", "Owner débloqué avec succès");
        } catch (RuntimeException e) {
            redirectAttributes.addFlashAttribute("error", e.getMessage());
        }
        return "redirect:/admin/owners";
    }

    @PostMapping("/owners/{id}/delete")
    public String deleteOwner(@PathVariable Long id, RedirectAttributes redirectAttributes) {
        try {
            adminService.deleteOwner(id);
            redirectAttributes.addFlashAttribute("success", "Owner supprimé avec succès");
        } catch (RuntimeException e) {
            redirectAttributes.addFlashAttribute("error", e.getMessage());
        }
        return "redirect:/admin/owners";
    }
}
