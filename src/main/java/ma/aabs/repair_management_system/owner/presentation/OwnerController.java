package ma.aabs.repair_management_system.owner.presentation;

import jakarta.validation.Valid;
import ma.aabs.repair_management_system.repairer.service.dto.RepairerCreationResult;
import ma.aabs.repair_management_system.repairer.service.dto.RepairerRequest;
import ma.aabs.repair_management_system.owner.service.dto.StoreRequest;
import ma.aabs.repair_management_system.repairer.dao.entities.Repairer;
import ma.aabs.repair_management_system.owner.dao.entities.Store;
import ma.aabs.repair_management_system.owner.service.impl.OwnerService;
import ma.aabs.repair_management_system.repairer.service.impl.RepairerPasswordEmailService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
@RequestMapping("/owner")
public class OwnerController {

    @Autowired
    private OwnerService ownerService;

    @Autowired
    private RepairerPasswordEmailService repairerPasswordEmailService;

    // ─── Stores ──────────────────────────────────────────────────────────────

    @GetMapping("/stores")
    public String stores(Model model) {
        model.addAttribute("stores", ownerService.getStores());
        return "dashboard/owner/stores";
    }

    @GetMapping("/stores/new")
    public String newStore(Model model) {
        model.addAttribute("storeRequest", new StoreRequest());
        return "dashboard/owner/store-form";
    }

    @PostMapping("/stores")
    public String createStore(@Valid @ModelAttribute("storeRequest") StoreRequest request,
                              BindingResult result,
                              Model model,
                              RedirectAttributes redirectAttributes) {
        if (result.hasErrors()) {
            return "dashboard/owner/store-form";
        }
        try {
            ownerService.createStore(request);
            redirectAttributes.addFlashAttribute("success", "Magasin ajouté avec succès");
        } catch (RuntimeException e) {
            model.addAttribute("error", e.getMessage());
            return "dashboard/owner/store-form";
        }
        return "redirect:/owner/stores";
    }

    @GetMapping("/stores/{id}/edit")
    public String editStore(@PathVariable Long id, Model model) {
        Store store = ownerService.getStore(id);
        StoreRequest request = new StoreRequest();
        request.setName(store.getName());
        request.setAddress(store.getAddress());
        request.setPhoneNumber(store.getPhoneNumber());
        request.setCity(store.getCity());
        request.setActive(store.isActive());
        request.setMaxRepairers(store.getMaxRepairers());

        model.addAttribute("store", store);
        model.addAttribute("storeRequest", request);
        return "dashboard/owner/store-form";
    }

    @PostMapping("/stores/{id}/edit")
    public String updateStore(@PathVariable Long id,
                              @Valid @ModelAttribute("storeRequest") StoreRequest request,
                              BindingResult result,
                              Model model,
                              RedirectAttributes redirectAttributes) {
        if (result.hasErrors()) {
            model.addAttribute("store", ownerService.getStore(id));
            return "dashboard/owner/store-form";
        }
        try {
            ownerService.updateStore(id, request);
            redirectAttributes.addFlashAttribute("success", "Magasin modifié avec succès");
        } catch (RuntimeException e) {
            model.addAttribute("store", ownerService.getStore(id));
            model.addAttribute("error", e.getMessage());
            return "dashboard/owner/store-form";
        }
        return "redirect:/owner/stores";
    }

    @PostMapping("/stores/{id}/delete")
    public String deleteStore(@PathVariable Long id, RedirectAttributes redirectAttributes) {
        try {
            ownerService.deleteStore(id);
            redirectAttributes.addFlashAttribute("success", "Magasin supprimé avec succès");
        } catch (RuntimeException e) {
            redirectAttributes.addFlashAttribute("error", e.getMessage());
        }
        return "redirect:/owner/stores";
    }

    // ─── Repairers ────────────────────────────────────────────────────────────

    @GetMapping("/repairers")
    public String repairers(Model model) {
        model.addAttribute("repairers", ownerService.getRepairers());
        return "dashboard/owner/repairers";
    }

    @GetMapping("/repairers/new")
    public String newRepairer(Model model) {
        model.addAttribute("repairerRequest", new RepairerRequest());
        model.addAttribute("stores", ownerService.getStores());
        return "dashboard/owner/repairer-form";
    }

    @PostMapping("/repairers")
    public String createRepairer(@Valid @ModelAttribute("repairerRequest") RepairerRequest request,
                                 BindingResult result,
                                 Model model,
                                 RedirectAttributes redirectAttributes) {
        if (result.hasErrors()) {
            model.addAttribute("stores", ownerService.getStores());
            return "dashboard/owner/repairer-form";
        }
        try {
            RepairerCreationResult resultCreation = ownerService.createRepairer(request);
            try {
                repairerPasswordEmailService.sendGeneratedPassword(
                        resultCreation.getRepairer(),
                        resultCreation.getGeneratedPassword()
                );
                redirectAttributes.addFlashAttribute("success", "Réparateur créé avec succès. Le mot de passe a été envoyé par email.");
            } catch (RuntimeException mailException) {
                redirectAttributes.addFlashAttribute("success", "Réparateur créé avec succès");
                redirectAttributes.addFlashAttribute("warning", "Le compte est créé, mais l'email du mot de passe n'a pas pu être envoyé.");
            }
            redirectAttributes.addFlashAttribute("generatedPassword", resultCreation.getGeneratedPassword());
        } catch (RuntimeException e) {
            model.addAttribute("stores", ownerService.getStores());
            model.addAttribute("error", e.getMessage());
            return "dashboard/owner/repairer-form";
        }
        return "redirect:/owner/repairers";
    }

    @GetMapping("/repairers/{id}/edit")
    public String editRepairer(@PathVariable Long id, Model model) {
        Repairer repairer = ownerService.getRepairer(id);
        RepairerRequest request = new RepairerRequest();
        request.setUsername(repairer.getUsername());
        request.setEmail(repairer.getEmail());
        request.setFirstName(repairer.getFirstName());
        request.setLastName(repairer.getLastName());
        request.setPhoneNumber(repairer.getPhoneNumber());
        request.setAddress(repairer.getAddress());
        request.setSpecialization(repairer.getSpecialization());
        request.setExperienceYears(repairer.getExperienceYears());
        request.setHourlyRate(repairer.getHourlyRate());
        request.setSkills(repairer.getSkills());
        request.setCertification(repairer.getCertification());
        if (repairer.getStores() != null) {
            request.setStoreIds(repairer.getStores().stream()
                    .map(Store::getId)
                    .toList());
        }

        model.addAttribute("repairer", repairer);
        model.addAttribute("repairerRequest", request);
        model.addAttribute("stores", ownerService.getStores());
        return "dashboard/owner/repairer-form";
    }

    @PostMapping("/repairers/{id}/edit")
    public String updateRepairer(@PathVariable Long id,
                                 @Valid @ModelAttribute("repairerRequest") RepairerRequest request,
                                 BindingResult result,
                                 Model model,
                                 RedirectAttributes redirectAttributes) {
        if (result.hasErrors()) {
            model.addAttribute("repairer", ownerService.getRepairer(id));
            model.addAttribute("stores", ownerService.getStores());
            return "dashboard/owner/repairer-form";
        }
        try {
            ownerService.updateRepairer(id, request);
            redirectAttributes.addFlashAttribute("success", "Réparateur modifié avec succès");
            return "redirect:/owner/repairers";
        } catch (RuntimeException e) {
            model.addAttribute("repairer", ownerService.getRepairer(id));
            model.addAttribute("stores", ownerService.getStores());
            model.addAttribute("error", e.getMessage());
            return "dashboard/owner/repairer-form";
        }
    }

    @PostMapping("/repairers/{id}/block")
    public String blockRepairer(@PathVariable Long id, RedirectAttributes redirectAttributes) {
        try {
            ownerService.blockRepairer(id);
            redirectAttributes.addFlashAttribute("success", "Réparateur bloqué avec succès");
        } catch (RuntimeException e) {
            redirectAttributes.addFlashAttribute("error", e.getMessage());
        }
        return "redirect:/owner/repairers";
    }

    @PostMapping("/repairers/{id}/unblock")
    public String unblockRepairer(@PathVariable Long id, RedirectAttributes redirectAttributes) {
        try {
            ownerService.unblockRepairer(id);
            redirectAttributes.addFlashAttribute("success", "Réparateur débloqué avec succès");
        } catch (RuntimeException e) {
            redirectAttributes.addFlashAttribute("error", e.getMessage());
        }
        return "redirect:/owner/repairers";
    }

    @PostMapping("/repairers/{id}/delete")
    public String deleteRepairer(@PathVariable Long id, RedirectAttributes redirectAttributes) {
        try {
            ownerService.deleteRepairer(id);
            redirectAttributes.addFlashAttribute("success", "Réparateur supprimé avec succès");
        } catch (RuntimeException e) {
            redirectAttributes.addFlashAttribute("error", e.getMessage());
        }
        return "redirect:/owner/repairers";
    }

}
