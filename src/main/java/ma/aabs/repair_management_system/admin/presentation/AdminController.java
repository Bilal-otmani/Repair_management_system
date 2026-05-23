package ma.aabs.repair_management_system.admin.presentation;

import lombok.RequiredArgsConstructor;
import ma.aabs.repair_management_system.admin.service.impl.AdminService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

@Controller
@RequestMapping("/admin")
@RequiredArgsConstructor
public class AdminController {

    private final AdminService adminService;

    @GetMapping({"", "/dashboard"})
    public String dashboard(Model model) {
        model.addAttribute("serverInfo", adminService.getServerInfo());
        return "dashboard/admin/dashboard";
    }
}
