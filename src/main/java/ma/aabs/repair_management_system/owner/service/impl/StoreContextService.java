package ma.aabs.repair_management_system.owner.service.impl;

import jakarta.servlet.http.HttpSession;
import lombok.RequiredArgsConstructor;
import ma.aabs.repair_management_system.auth.dao.entities.User;
import ma.aabs.repair_management_system.auth.service.impl.AuthService;
import ma.aabs.repair_management_system.owner.dao.entities.Owner;
import ma.aabs.repair_management_system.owner.dao.entities.Store;
import ma.aabs.repair_management_system.repairer.dao.entities.Repairer;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
@RequiredArgsConstructor
public class StoreContextService {

    private final HttpSession session;
    private final AuthService authService;
    private final OwnerService ownerService;

    private static final String CURRENT_STORE_ID = "currentStoreId";

    public Long getCurrentStoreId() {
        Long storeId = (Long) session.getAttribute(CURRENT_STORE_ID);
        if (storeId == null) {
            // Default to first available store if none selected
            List<Store> stores = getAvailableStores();
            if (!stores.isEmpty()) {
                storeId = stores.get(0).getId();
                setCurrentStoreId(storeId);
            }
        }
        return storeId;
    }

    public void setCurrentStoreId(Long storeId) {
        // Validate that user has access to this store
        boolean hasAccess = getAvailableStores().stream()
                .anyMatch(s -> s.getId().equals(storeId));
        if (hasAccess) {
            session.setAttribute(CURRENT_STORE_ID, storeId);
        }
    }

    public List<Store> getAvailableStores() {
        User currentUser = authService.getCurrentUser();
        if (currentUser instanceof Repairer repairer) {
            return repairer.getStores();
        }
        if (currentUser instanceof Owner) {
            return ownerService.getStores();
        }
        return List.of();
    }
    
    public Optional<Store> getCurrentStore() {
        Long id = getCurrentStoreId();
        if (id == null) return Optional.empty();
        return getAvailableStores().stream()
                .filter(s -> s.getId().equals(id))
                .findFirst();
    }
}
