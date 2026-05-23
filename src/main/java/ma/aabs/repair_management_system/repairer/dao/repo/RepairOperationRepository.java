package ma.aabs.repair_management_system.repairer.dao.repo;

import ma.aabs.repair_management_system.owner.dao.entities.Owner;
import ma.aabs.repair_management_system.repairer.dao.entities.Repairer;
import ma.aabs.repair_management_system.owner.dao.entities.Store;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.math.BigDecimal;
import java.util.List;
import java.util.Optional;

@Repository
public interface RepairOperationRepository extends JpaRepository<RepairOperation, Long> {

    List<RepairOperation> findByRepairerOrderByCreatedAtDesc(Repairer repairer);

    List<RepairOperation> findByRepairerAndStoreIdOrderByCreatedAtDesc(Repairer repairer, Long storeId);

    Optional<RepairOperation> findByIdAndRepairer(Long id, Repairer repairer);

    long countByRepairer(Repairer repairer);

    @Query("SELECT COALESCE(SUM(o.price), 0) FROM RepairOperation o WHERE o.repairer = :repairer")
    BigDecimal sumGainByRepairer(@Param("repairer") Repairer repairer);

    @Query("SELECT COALESCE(SUM(o.price), 0) FROM RepairOperation o WHERE o.store = :store")
    BigDecimal sumGainByStore(@Param("store") Store store);

    @Query("SELECT COALESCE(SUM(o.price), 0) FROM RepairOperation o WHERE o.store.owner = :owner")
    BigDecimal sumGainByOwner(@Param("owner") Owner owner);
}
