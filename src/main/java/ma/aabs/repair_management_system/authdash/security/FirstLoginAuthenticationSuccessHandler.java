package ma.aabs.repair_management_system.authdash.security;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import ma.aabs.repair_management_system.authdash.entity.User;
import ma.aabs.repair_management_system.authdash.entity.UserRole;
import ma.aabs.repair_management_system.authdash.repository.UserRepository;
import org.springframework.security.core.Authentication;
import org.springframework.security.web.authentication.AuthenticationSuccessHandler;
import org.springframework.security.web.DefaultRedirectStrategy;
import org.springframework.security.web.RedirectStrategy;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;

import java.io.IOException;
import java.time.LocalDateTime;

@Component
public class FirstLoginAuthenticationSuccessHandler implements AuthenticationSuccessHandler {

    private final UserRepository userRepository;
    private final RedirectStrategy redirectStrategy = new DefaultRedirectStrategy();

    public FirstLoginAuthenticationSuccessHandler(UserRepository userRepository) {
        this.userRepository = userRepository;
    }

    @Override
    @Transactional
    public void onAuthenticationSuccess(HttpServletRequest request,
                                        HttpServletResponse response,
                                        Authentication authentication) throws IOException, ServletException {
        User user = userRepository.findByUsername(authentication.getName())
                .orElseThrow(() -> new ServletException("Utilisateur introuvable"));

        userRepository.updateLastLogin(user.getId(), LocalDateTime.now());

        if (user.getRole() == UserRole.ADMIN) {
            redirectStrategy.sendRedirect(request, response, "/admin/owners");
            return;
        }

        if (user.getRole() == UserRole.REPARATOR && user.isMustChangePassword()) {
            redirectStrategy.sendRedirect(request, response, "/first-login/change-password");
            return;
        }

        redirectStrategy.sendRedirect(request, response, "/dashboard");
    }
}
