package ma.aabs.repair_management_system.owner.dao.repo;

import ma.aabs.repair_management_system.owner.dao.entities.Owner;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.Optional;

@Repository
public interface OwnerRepository extends JpaRepository<Owner, Long> {

    Optional<Owner> findByTaxNumber(String taxNumber);
    Optional<Owner> findByUsername(String username);
}
