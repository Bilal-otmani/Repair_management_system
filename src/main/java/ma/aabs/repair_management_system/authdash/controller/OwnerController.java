package ma.aabs.repair_management_system.authdash.controller;

import jakarta.validation.Valid;
import ma.aabs.repair_management_system.authdash.dto.RepairerCreationResult;
import ma.aabs.repair_management_system.authdash.dto.RepairerRequest;
import ma.aabs.repair_management_system.authdash.dto.StoreRequest;
import ma.aabs.repair_management_system.authdash.entity.Store;
import ma.aabs.repair_management_system.authdash.service.OwnerService;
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

    @GetMapping("/stores")
    public String stores(Model model) {
        model.addAttribute("stores", ownerService.getStores());
        model.addAttribute("storeRequest", new StoreRequest());
        return "owner/stores";
    }

    @PostMapping("/stores")
    public String createStore(@Valid @ModelAttribute("storeRequest") StoreRequest request,
                              BindingResult result,
                              RedirectAttributes redirectAttributes) {
        if (result.hasErrors()) {
            redirectAttributes.addFlashAttribute("error", "Le nom du magasin est obligatoire");
            return "redirect:/owner/stores";
        }

        try {
            ownerService.createStore(request);
            redirectAttributes.addFlashAttribute("success", "Magasin ajouté avec succès");
        } catch (RuntimeException e) {
            redirectAttributes.addFlashAttribute("error", e.getMessage());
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
        return "owner/store-form";
    }

    @PostMapping("/stores/{id}/edit")
    public String updateStore(@PathVariable Long id,
                              @Valid @ModelAttribute("storeRequest") StoreRequest request,
                              BindingResult result,
                              RedirectAttributes redirectAttributes) {
        if (result.hasErrors()) {
            redirectAttributes.addFlashAttribute("error", "Le nom du magasin est obligatoire");
            return "redirect:/owner/stores/" + id + "/edit";
        }

        try {
            ownerService.updateStore(id, request);
            redirectAttributes.addFlashAttribute("success", "Magasin modifié avec succès");
        } catch (RuntimeException e) {
            redirectAttributes.addFlashAttribute("error", e.getMessage());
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

    @GetMapping("/repairers")
    public String repairers(Model model) {
        model.addAttribute("repairers", ownerService.getRepairers());
        model.addAttribute("repairerRequest", new RepairerRequest());
        model.addAttribute("stores", ownerService.getStores());
        return "owner/repairers";
    }

    @PostMapping("/repairers")
    public String createRepairer(@Valid @ModelAttribute("repairerRequest") RepairerRequest request,
                                 BindingResult result,
                                 RedirectAttributes redirectAttributes) {
        if (result.hasErrors()) {
            redirectAttributes.addFlashAttribute("error", "Veuillez remplir les champs obligatoires");
            return "redirect:/owner/repairers";
        }

        try {
            RepairerCreationResult resultCreation = ownerService.createRepairer(request);
            redirectAttributes.addFlashAttribute("success", "Réparateur créé avec succès");
            redirectAttributes.addFlashAttribute("generatedPassword", resultCreation.getGeneratedPassword());
        } catch (RuntimeException e) {
            redirectAttributes.addFlashAttribute("error", e.getMessage());
        }

        return "redirect:/owner/repairers";
    }

    @GetMapping("/gains")
    public String gains(Model model) {
        model.addAttribute("totalGain", ownerService.getTotalGain());
        model.addAttribute("storeGains", ownerService.getStoreGains());
        model.addAttribute("repairerGains", ownerService.getRepairerGains());
        return "owner/gains";
    }
}
