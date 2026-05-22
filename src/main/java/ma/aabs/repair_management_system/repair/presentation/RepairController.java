package ma.aabs.repair_management_system.repair.presentation;

import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import ma.aabs.repair_management_system.repair.dao.repo.ClientRepo;
import ma.aabs.repair_management_system.repair.service.dto.ClientDTO;
import ma.aabs.repair_management_system.repair.service.dto.DeviceNoteDTO;
import ma.aabs.repair_management_system.repair.service.dto.RepairDTO;
import ma.aabs.repair_management_system.repair.service.dto.RepairDeviceDTO;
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
    private final ClientRepo clientRepo;

    @GetMapping
    public String list(
            @RequestParam(value = "query", required = false) String query,
            @RequestParam(value = "status", required = false) Integer status,
            @RequestParam(value = "storeId", required = false) Long storeId,
            @RequestParam(value = "repairerId", required = false) Long repairerId,
            @PageableDefault(size = 10, sort = "createdAt", direction = Sort.Direction.DESC) Pageable pageable,
            Model model) {

        Page<RepairDTO> repairsPage = repairService.search(query, status, storeId, repairerId, pageable);
        
        model.addAttribute("repairsPage", repairsPage);
        model.addAttribute("repairs", repairsPage.getContent());
        model.addAttribute("query", query);
        model.addAttribute("status", status);
        model.addAttribute("storeId", storeId);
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
        repairService.create(repair);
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
