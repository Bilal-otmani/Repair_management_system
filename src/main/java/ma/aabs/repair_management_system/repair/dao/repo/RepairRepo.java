package ma.aabs.repair_management_system.repair.dao.repo;

import ma.aabs.repair_management_system.repair.dao.entities.Repair;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.data.jpa.repository.EntityGraph;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.JpaSpecificationExecutor;

import java.util.List;
import java.util.Optional;

public interface RepairRepo extends JpaRepository<Repair, String>, JpaSpecificationExecutor<Repair> {
    Optional<Repair> findByTrackingCode(String trackingCode);
    Optional<Repair> findTopByClient_PhoneNumberOrderByCreatedAtDesc(String phoneNumber);
    Optional<Repair> findFirstByRepairDevices_ImeiOrderByCreatedAtDesc(String imei);

    @EntityGraph(attributePaths = {"client", "facture", "store", "repairer"})
    @Override
    Page<Repair> findAll(Specification<Repair> spec, Pageable pageable);

    @Override
    List<Repair> findAll(Specification<Repair> spec);
}
