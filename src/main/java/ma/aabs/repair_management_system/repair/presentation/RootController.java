package ma.aabs.repair_management_system.repair.presentation;

import lombok.RequiredArgsConstructor;
import ma.aabs.repair_management_system.repair.service.dto.RepairDTO;
import ma.aabs.repair_management_system.repair.service.facade.RepairService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
@RequiredArgsConstructor
public class RootController {

    private final RepairService repairService;

    @GetMapping("/")
    public String index(@RequestParam(required = false) String code, Model model) {
        if (code != null && !code.isEmpty()) {
            return "redirect:/tracking/" + code;
        }
        return "index";
    }

    @GetMapping("/dashboard")
    public String dashboard() {
        return "redirect:/dashboard/repairs";
    }

    @PostMapping("/tracking")
    public String handleTrackingSearch(@RequestParam String code, Model model) {
        try {
            RepairDTO repair = repairService.findByClientInput(code.trim());
            return "redirect:/tracking/" + repair.getTrackingCode();
        } catch (Exception e) {
            model.addAttribute("error", "home.error.not.found");
            model.addAttribute("currentCode", code);
            return "index";
        }
    }

    @GetMapping("/tracking/{code}")
    public String trackingStatus(@PathVariable String code, Model model) {
        try {
            RepairDTO repair = repairService.findByTrackingCode(code);
            model.addAttribute("repair", repair);
        } catch (Exception e) {
            model.addAttribute("error", "home.error.not.found");
        }
        model.addAttribute("currentCode", code);
        return "index";
    }
}
