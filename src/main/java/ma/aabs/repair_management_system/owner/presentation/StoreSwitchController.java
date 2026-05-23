package ma.aabs.repair_management_system.owner.presentation;

import lombok.RequiredArgsConstructor;
import ma.aabs.repair_management_system.owner.service.impl.StoreContextService;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

import jakarta.servlet.http.HttpServletRequest;

@Controller
@RequiredArgsConstructor
public class StoreSwitchController {

    private final StoreContextService storeContextService;

    @GetMapping("/switch-store")
    public String switchStore(@RequestParam Long storeId, HttpServletRequest request) {
        storeContextService.setCurrentStoreId(storeId);
        
        // Redirect back to the previous page
        String referer = request.getHeader("Referer");
        if (referer != null && !referer.contains("/switch-store")) {
            return "redirect:" + referer;
        }
        return "redirect:/dashboard/repairs";
    }
}
