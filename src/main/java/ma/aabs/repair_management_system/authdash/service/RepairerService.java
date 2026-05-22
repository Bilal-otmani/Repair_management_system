package ma.aabs.repair_management_system.authdash.service;

import ma.aabs.repair_management_system.authdash.dto.RepairOperationRequest;
import ma.aabs.repair_management_system.authdash.entity.RepairOperation;
import ma.aabs.repair_management_system.authdash.entity.Repairer;
import ma.aabs.repair_management_system.authdash.entity.Store;
import ma.aabs.repair_management_system.authdash.entity.User;
import ma.aabs.repair_management_system.authdash.repository.RepairOperationRepository;
import ma.aabs.repair_management_system.authdash.repository.StoreRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.util.List;

@Service
public class RepairerService {

    @Autowired
    private AuthService authService;

    @Autowired
    private RepairOperationRepository operationRepository;

    @Autowired
    private StoreRepository storeRepository;

    public Repairer getCurrentRepairer() {
        User currentUser = authService.getCurrentUser();
        if (!(currentUser instanceof Repairer)) {
            throw new RuntimeException("Accès réservé au réparateur");
        }
        return (Repairer) currentUser;
    }

    public List<RepairOperation> getOperations() {
        return operationRepository.findByRepairerOrderByCreatedAtDesc(getCurrentRepairer());
    }

    public RepairOperation getOperation(Long id) {
        return operationRepository.findByIdAndRepairer(id, getCurrentRepairer())
                .orElseThrow(() -> new RuntimeException("Opération introuvable"));
    }

    public List<Store> getAvailableStores() {
        Repairer repairer = getCurrentRepairer();
        return repairer.getStores();
    }

    public BigDecimal getTotalGain() {
        return operationRepository.sumGainByRepairer(getCurrentRepairer());
    }

    public long countOperations() {
        return operationRepository.countByRepairer(getCurrentRepairer());
    }

    @Transactional
    public RepairOperation createOperation(RepairOperationRequest request) {
        RepairOperation operation = new RepairOperation();
        operation.setRepairer(getCurrentRepairer());
        fillOperation(operation, request);
        return operationRepository.save(operation);
    }

    @Transactional
    public RepairOperation updateOperation(Long id, RepairOperationRequest request) {
        RepairOperation operation = getOperation(id);
        fillOperation(operation, request);
        return operationRepository.save(operation);
    }

    @Transactional
    public void deleteOperation(Long id) {
        RepairOperation operation = getOperation(id);
        operationRepository.delete(operation);
    }

    private void fillOperation(RepairOperation operation, RepairOperationRequest request) {
        Repairer repairer = getCurrentRepairer();
        Store store = storeRepository.findByIdAndOwner(request.getStoreId(), repairer.getOwner())
                .orElseThrow(() -> new RuntimeException("Magasin invalide"));
        boolean assignedToRepairer = repairer.getStores() != null && repairer.getStores().stream()
                .anyMatch(assignedStore -> assignedStore.getId().equals(store.getId()));
        if (!assignedToRepairer) {
            throw new RuntimeException("Ce magasin n'est pas assigné à ce réparateur");
        }

        operation.setStore(store);
        operation.setDevice(request.getDevice());
        operation.setBreakdown(request.getBreakdown());
        operation.setComment(request.getComment());
        operation.setPrice(request.getPrice() == null ? BigDecimal.ZERO : request.getPrice());
        operation.setStatus(request.getStatus());
    }
}
