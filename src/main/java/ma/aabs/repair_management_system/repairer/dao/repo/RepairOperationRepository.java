package ma.aabs.repair_management_system.authdash.repository;

import ma.aabs.repair_management_system.authdash.entity.Owner;
import ma.aabs.repair_management_system.authdash.entity.RepairOperation;
import ma.aabs.repair_management_system.authdash.entity.Repairer;
import ma.aabs.repair_management_system.authdash.entity.Store;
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

    Optional<RepairOperation> findByIdAndRepairer(Long id, Repairer repairer);

    long countByRepairer(Repairer repairer);

    @Query("SELECT COALESCE(SUM(o.price), 0) FROM RepairOperation o WHERE o.repairer = :repairer")
    BigDecimal sumGainByRepairer(@Param("repairer") Repairer repairer);

    @Query("SELECT COALESCE(SUM(o.price), 0) FROM RepairOperation o WHERE o.store = :store")
    BigDecimal sumGainByStore(@Param("store") Store store);

    @Query("SELECT COALESCE(SUM(o.price), 0) FROM RepairOperation o WHERE o.store.owner = :owner")
    BigDecimal sumGainByOwner(@Param("owner") Owner owner);
}
