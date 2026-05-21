package ma.aabs.repair_management_system.authdash.repository;

import ma.aabs.repair_management_system.authdash.entity.Owner;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface OwnerRepository extends JpaRepository<Owner, Long> {
}
