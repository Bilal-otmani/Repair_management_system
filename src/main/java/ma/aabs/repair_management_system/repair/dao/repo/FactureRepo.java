package ma.aabs.repair_management_system.repair.dao.repo;

import ma.aabs.repair_management_system.repair.dao.entities.Facture;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.Optional;

@Repository
public interface FactureRepo extends JpaRepository<Facture, String> {
    Optional<Facture> findByRepairId(String repairId);
}
