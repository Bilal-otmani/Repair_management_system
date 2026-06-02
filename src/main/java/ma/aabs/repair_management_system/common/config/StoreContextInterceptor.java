package ma.aabs.repair_management_system.common.config;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lombok.RequiredArgsConstructor;
import ma.aabs.repair_management_system.admin.service.impl.SettingsService;
import ma.aabs.repair_management_system.auth.service.impl.AuthService;
import ma.aabs.repair_management_system.owner.service.impl.StoreContextService;
import org.springframework.stereotype.Component;
import org.springframework.web.servlet.HandlerInterceptor;
import org.springframework.web.servlet.ModelAndView;

@Component
@RequiredArgsConstructor
@lombok.extern.slf4j.Slf4j
public class StoreContextInterceptor implements HandlerInterceptor {

    private final StoreContextService storeContextService;
    private final AuthService authService;
    private final SettingsService settingsService;

    @Override
    public void postHandle(HttpServletRequest request, HttpServletResponse response, Object handler, ModelAndView modelAndView) {
        if (modelAndView != null && !modelAndView.getViewName().startsWith("redirect:")) {
            try {
                ma.aabs.repair_management_system.auth.dao.entities.User currentUser = authService.getCurrentUser();
                modelAndView.addObject("currentUser", currentUser);
            } catch (Exception e) {
                log.debug("StoreContextInterceptor: User context not available for {}", request.getRequestURI());
            }
            modelAndView.addObject("currentStore", storeContextService.getCurrentStore().orElse(null));
            modelAndView.addObject("availableStores", storeContextService.getAvailableStores());
            modelAndView.addObject("appSettings", settingsService.getSettings());
        }
    }
}
