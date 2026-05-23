package ma.aabs.repair_management_system.owner.dao.repo;

import ma.aabs.repair_management_system.owner.dao.entities.Owner;
import ma.aabs.repair_management_system.owner.dao.entities.Store;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface StoreRepository extends JpaRepository<Store, Long> {

    List<Store> findByOwner(Owner owner);

    Optional<Store> findByIdAndOwner(Long id, Owner owner);
}
