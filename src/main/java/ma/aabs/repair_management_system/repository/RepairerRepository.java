package ma.aabs.repair_management_system.repository;

import ma.aabs.repair_management_system.entity.Owner;
import ma.aabs.repair_management_system.entity.Repairer;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface RepairerRepository extends JpaRepository<Repairer, Long> {

    List<Repairer> findByOwner(Owner owner);

    Optional<Repairer> findByIdAndOwner(Long id, Owner owner);
}
