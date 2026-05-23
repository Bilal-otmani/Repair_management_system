package ma.aabs.repair_management_system.repair.dao.specs;

import jakarta.persistence.criteria.Join;
import jakarta.persistence.criteria.JoinType;
import ma.aabs.repair_management_system.owner.dao.entities.Owner;
import ma.aabs.repair_management_system.repairer.dao.entities.Repairer;
import ma.aabs.repair_management_system.repair.dao.entities.Repair;
import ma.aabs.repair_management_system.repair.dao.entities.Client;
import org.springframework.data.jpa.domain.Specification;

public class RepairSpecs {

    public static Specification<Repair> hasStatus(Integer status) {
        return (root, query, cb) -> status == null ? null : cb.equal(root.get("statusGlobal"), status);
    }

    public static Specification<Repair> matchesQuery(String queryText) {
        return (root, query, cb) -> {
            if (queryText == null || queryText.isEmpty()) return null;
            
            String pattern = "%" + queryText.toLowerCase() + "%";
            Join<Repair, Client> clientJoin = root.join("client", JoinType.LEFT);
            
            return cb.or(
                    cb.like(cb.lower(root.get("trackingCode")), pattern),
                    cb.like(cb.lower(clientJoin.get("name")), pattern),
                    cb.like(cb.lower(clientJoin.get("phoneNumber")), pattern)
            );
        };
    }

    public static Specification<Repair> hasStore(Long storeId) {
        return (root, query, cb) -> storeId == null ? null : cb.equal(root.get("store").get("id"), storeId);
    }

    public static Specification<Repair> hasRepairer(Long repairerId) {
        return (root, query, cb) -> repairerId == null ? null : cb.equal(root.get("repairer").get("id"), repairerId);
    }

    public static Specification<Repair> belongsToOwner(Owner owner) {
        return (root, query, cb) -> owner == null ? null : cb.equal(root.get("store").get("owner"), owner);
    }

    public static Specification<Repair> belongsToRepairer(Repairer repairer) {
        return (root, query, cb) -> repairer == null ? null : cb.equal(root.get("repairer"), repairer);
    }
}
