package ma.aabs.repair_management_system.authdash.controller;

import jakarta.validation.Valid;
import ma.aabs.repair_management_system.authdash.dto.RepairOperationRequest;
import ma.aabs.repair_management_system.authdash.entity.OperationStatus;
import ma.aabs.repair_management_system.authdash.entity.RepairOperation;
import ma.aabs.repair_management_system.authdash.service.RepairerService;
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
@RequestMapping("/repairer")
public class RepairerController {

    @Autowired
    private RepairerService repairerService;

    @GetMapping("/operations")
    public String operations(Model model) {
        model.addAttribute("operations", repairerService.getOperations());
        model.addAttribute("stores", repairerService.getAvailableStores());
        model.addAttribute("statuses", OperationStatus.values());
        model.addAttribute("operationRequest", new RepairOperationRequest());
        model.addAttribute("totalGain", repairerService.getTotalGain());
        model.addAttribute("totalOperations", repairerService.countOperations());
        return "repairer/operations";
    }

    @PostMapping("/operations")
    public String createOperation(@Valid @ModelAttribute("operationRequest") RepairOperationRequest request,
                                  BindingResult result,
                                  RedirectAttributes redirectAttributes) {
        if (result.hasErrors()) {
            redirectAttributes.addFlashAttribute("error", "Veuillez remplir les champs obligatoires");
            return "redirect:/repairer/operations";
        }

        try {
            repairerService.createOperation(request);
            redirectAttributes.addFlashAttribute("success", "Opération ajoutée avec succès");
        } catch (RuntimeException e) {
            redirectAttributes.addFlashAttribute("error", e.getMessage());
        }

        return "redirect:/repairer/operations";
    }

    @GetMapping("/operations/{id}/edit")
    public String editOperation(@PathVariable Long id, Model model) {
        RepairOperation operation = repairerService.getOperation(id);
        RepairOperationRequest request = new RepairOperationRequest();
        request.setStoreId(operation.getStore().getId());
        request.setDevice(operation.getDevice());
        request.setBreakdown(operation.getBreakdown());
        request.setComment(operation.getComment());
        request.setPrice(operation.getPrice());
        request.setStatus(operation.getStatus());

        model.addAttribute("operation", operation);
        model.addAttribute("stores", repairerService.getAvailableStores());
        model.addAttribute("statuses", OperationStatus.values());
        model.addAttribute("operationRequest", request);
        return "repairer/operation-form";
    }

    @PostMapping("/operations/{id}/edit")
    public String updateOperation(@PathVariable Long id,
                                  @Valid @ModelAttribute("operationRequest") RepairOperationRequest request,
                                  BindingResult result,
                                  RedirectAttributes redirectAttributes) {
        if (result.hasErrors()) {
            redirectAttributes.addFlashAttribute("error", "Veuillez remplir les champs obligatoires");
            return "redirect:/repairer/operations/" + id + "/edit";
        }

        try {
            repairerService.updateOperation(id, request);
            redirectAttributes.addFlashAttribute("success", "Opération modifiée avec succès");
        } catch (RuntimeException e) {
            redirectAttributes.addFlashAttribute("error", e.getMessage());
        }

        return "redirect:/repairer/operations";
    }

    @PostMapping("/operations/{id}/delete")
    public String deleteOperation(@PathVariable Long id, RedirectAttributes redirectAttributes) {
        try {
            repairerService.deleteOperation(id);
            redirectAttributes.addFlashAttribute("success", "Opération supprimée avec succès");
        } catch (RuntimeException e) {
            redirectAttributes.addFlashAttribute("error", e.getMessage());
        }

        return "redirect:/repairer/operations";
    }
}
