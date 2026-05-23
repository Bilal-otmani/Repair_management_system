package ma.aabs.repair_management_system.owner.config;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lombok.RequiredArgsConstructor;
import ma.aabs.repair_management_system.owner.service.impl.StoreContextService;
import org.springframework.stereotype.Component;
import org.springframework.web.servlet.HandlerInterceptor;
import org.springframework.web.servlet.ModelAndView;

@Component
@RequiredArgsConstructor
public class StoreContextInterceptor implements HandlerInterceptor {

    private final StoreContextService storeContextService;
    private final ma.aabs.repair_management_system.auth.service.impl.AuthService authService;

    @Override
    public void postHandle(HttpServletRequest request, HttpServletResponse response, Object handler, ModelAndView modelAndView) {
        if (modelAndView != null && !modelAndView.getViewName().startsWith("redirect:")) {
            try {
                modelAndView.addObject("currentUser", authService.getCurrentUser());
            } catch (Exception e) {
                // No user authenticated
            }
            modelAndView.addObject("currentStore", storeContextService.getCurrentStore().orElse(null));
            modelAndView.addObject("availableStores", storeContextService.getAvailableStores());
        }
    }
}
