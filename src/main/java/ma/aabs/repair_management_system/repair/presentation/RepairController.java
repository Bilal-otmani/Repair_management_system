package ma.aabs.repair_management_system.repair.presentation;

import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import ma.aabs.repair_management_system.auth.service.impl.AuthService;
import ma.aabs.repair_management_system.owner.service.impl.StoreContextService;
import ma.aabs.repair_management_system.repair.dao.repo.ClientRepo;
import ma.aabs.repair_management_system.repair.service.dto.ClientDTO;
import ma.aabs.repair_management_system.repair.service.dto.DeviceNoteDTO;
import ma.aabs.repair_management_system.repair.service.dto.PaymentDTO;
import ma.aabs.repair_management_system.repair.service.dto.RepairDTO;
import ma.aabs.repair_management_system.repair.service.dto.RepairDeviceDTO;
import ma.aabs.repair_management_system.repair.service.facade.PaymentService;
import ma.aabs.repair_management_system.repair.service.facade.RepairService;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.data.web.PageableDefault;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.ArrayList;
import java.util.Map;

@Controller
@RequestMapping("/dashboard/repairs")
@RequiredArgsConstructor
public class RepairController {

    private final RepairService repairService;
    private final PaymentService paymentService;
    private final ClientRepo clientRepo;
    private final StoreContextService storeContextService;
    private final AuthService authService;

    @GetMapping
    public String list(
            @RequestParam(value = "query", required = false) String query,
            @RequestParam(value = "status", required = false) Integer status,
            @RequestParam(value = "storeId", required = false) Long storeId,
            @RequestParam(value = "repairerId", required = false) Long repairerId,
            @PageableDefault(size = 10, sort = "createdAt", direction = Sort.Direction.DESC) Pageable pageable,
            Model model) {

        Long effectiveStoreId = storeId != null ? storeId : storeContextService.getCurrentStoreId();
        Page<RepairDTO> repairsPage = repairService.search(query, status, effectiveStoreId, repairerId, pageable);
        
        model.addAttribute("repairsPage", repairsPage);
        model.addAttribute("repairs", repairsPage.getContent());
        model.addAttribute("query", query);
        model.addAttribute("status", status);
        model.addAttribute("storeId", effectiveStoreId);
        model.addAttribute("repairerId", repairerId);
        model.addAttribute("stores", repairService.getAvailableStores());
        model.addAttribute("repairers", repairService.getAvailableRepairers());

        Sort.Order order = pageable.getSort().stream().findFirst().orElse(null);
        if (order != null) {
            model.addAttribute("sort", order.getProperty());
            model.addAttribute("dir", order.getDirection().name().toLowerCase());
        }
        
        return "dashboard/repairs/list";
    }

    @GetMapping("/create")
    public String createForm(Model model) {
        RepairDTO repair = new RepairDTO();
        repair.setRepairDevices(new ArrayList<>());
        repair.setNewClient(new ClientDTO());
        repair.setStoreId(storeContextService.getCurrentStoreId());
        
        ma.aabs.repair_management_system.auth.dao.entities.User currentUser = authService.getCurrentUser();
        if (currentUser instanceof ma.aabs.repair_management_system.repairer.dao.entities.Repairer) {
            repair.setRepairerId(currentUser.getId());
        }
        
        model.addAttribute("repair", repair);
        model.addAttribute("clients", clientRepo.findAll());
        model.addAttribute("stores", repairService.getAvailableStores());
        model.addAttribute("repairers", repairService.getAvailableRepairers());
        return "dashboard/repairs/form";
    }

    @PostMapping("/save")
    public String save(@Valid @ModelAttribute("repair") RepairDTO repair, BindingResult result, Model model, RedirectAttributes ra) {
        if (result.hasErrors()) {
            model.addAttribute("clients", clientRepo.findAll());
            model.addAttribute("stores", repairService.getAvailableStores());
            model.addAttribute("repairers", repairService.getAvailableRepairers());
            return "dashboard/repairs/form";
        }
        RepairDTO created = repairService.create(repair);
        ra.addFlashAttribute("newTrackingCode", created.getTrackingCode());
        if (created.getClient() != null) {
            ra.addFlashAttribute("clientPhone", created.getClient().getPhoneNumber());
            ra.addFlashAttribute("clientName", created.getClient().getName());
        }
        ra.addFlashAttribute("flashMsg", "repair.flash.created");
        return "redirect:/dashboard/repairs";
    }

    @GetMapping("/edit/{id}")
    public String editForm(@PathVariable String id, Model model) {
        model.addAttribute("repair", repairService.findById(id));
        model.addAttribute("clients", clientRepo.findAll());
        model.addAttribute("stores", repairService.getAvailableStores());
        model.addAttribute("repairers", repairService.getAvailableRepairers());
        return "dashboard/repairs/form";
    }

    @PostMapping("/update/{id}")
    public String update(@PathVariable String id, @Valid @ModelAttribute("repair") RepairDTO repair, BindingResult result, Model model, RedirectAttributes ra) {
        if (result.hasErrors()) {
            model.addAttribute("clients", clientRepo.findAll());
            model.addAttribute("stores", repairService.getAvailableStores());
            model.addAttribute("repairers", repairService.getAvailableRepairers());
            return "dashboard/repairs/form";
        }
        repairService.update(id, repair);
        ra.addFlashAttribute("flashMsg", "repair.flash.updated");
        return "redirect:/dashboard/repairs";
    }

    @GetMapping("/delete/{id}")
    public String delete(@PathVariable String id, RedirectAttributes ra) {
        repairService.delete(id);
        ra.addFlashAttribute("flashMsg", "repair.flash.deleted");
        return "redirect:/dashboard/repairs";
    }

    @GetMapping("/workshop/{id}")
    public String workshop(@PathVariable String id, Model model) {
        model.addAttribute("repair", repairService.findById(id));
        return "dashboard/repairs/workshop";
    }

    @GetMapping("/payment/{id}")
    public String paymentPage(@PathVariable String id, Model model) {
        RepairDTO repair = repairService.findById(id);
        java.util.List<PaymentDTO> payments = paymentService.getPaymentsForRepair(id);

        double totalEstimated = repair.getTotalPrice();
        double totalPaid = payments.stream().filter(p -> !p.isDiscount()).mapToDouble(PaymentDTO::getAmount).sum();
        double totalDiscount = payments.stream().filter(PaymentDTO::isDiscount).mapToDouble(p -> -p.getAmount()).sum();
        double balance = totalEstimated - totalDiscount - totalPaid;

        model.addAttribute("repair", repair);
        model.addAttribute("payments", payments);
        model.addAttribute("totalEstimated", totalEstimated);
        model.addAttribute("totalPaid", totalPaid);
        model.addAttribute("totalDiscount", totalDiscount);
        model.addAttribute("balance", balance);
        return "dashboard/repairs/payment";
    }

    @PostMapping("/payment/{id}/add")
    @ResponseBody
    public ResponseEntity<PaymentDTO> addPayment(@PathVariable String id, @RequestBody Map<String, Object> payload) {
        double amount = ((Number) payload.get("amount")).doubleValue();
        String note = payload.get("note") != null ? payload.get("note").toString() : "";
        boolean isDiscount = Boolean.TRUE.equals(payload.get("isDiscount"));
        boolean isTip = Boolean.TRUE.equals(payload.get("isTip"));
        
        if (isDiscount) amount = -Math.abs(amount);
        return ResponseEntity.ok(paymentService.addPayment(id, amount, note, isTip));
    }

    @PostMapping("/payment/{id}/remove/{paymentId}")
    @ResponseBody
    public ResponseEntity<?> removePayment(@PathVariable String id, @PathVariable String paymentId) {
        paymentService.removePayment(paymentId);
        return ResponseEntity.ok().build();
    }

    @PostMapping("/payment/{id}/finalize")
    @ResponseBody
    public ResponseEntity<Map<String, String>> finalizePayment(@PathVariable String id) {
        repairService.finalizePayment(id);
        return ResponseEntity.ok(Map.of(
                "pdfUrl", "/dashboard/factures/pdf/" + id,
                "factureUrl", "/dashboard/factures/repair/" + id
        ));
    }

    @PostMapping("/{repairId}/status")
    @ResponseBody
    public ResponseEntity<?> updateRepairStatus(@PathVariable String repairId, @RequestBody Map<String, Integer> payload) {
        int status = payload.get("status");
        repairService.updateRepairStatus(repairId, status);
        return ResponseEntity.ok().build();
    }

    @PostMapping("/devices/{deviceId}/status")
    @ResponseBody
    public ResponseEntity<?> updateDeviceStatus(@PathVariable String deviceId, @RequestBody Map<String, Integer> payload) {
        int status = payload.get("status");
        repairService.updateDeviceStatus(deviceId, status);
        return ResponseEntity.ok().build();
    }

    @PostMapping("/devices/{deviceId}/notes")
    @ResponseBody
    public ResponseEntity<DeviceNoteDTO> addNote(@PathVariable String deviceId, @RequestBody Map<String, String> payload) {
        String content = payload.get("content");
        if (content == null || content.isBlank()) return ResponseEntity.badRequest().build();
        return ResponseEntity.ok(repairService.addDeviceNote(deviceId, content.trim()));
    }
}
