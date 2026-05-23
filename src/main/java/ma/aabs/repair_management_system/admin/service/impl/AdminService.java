package ma.aabs.repair_management_system.admin.service.impl;

import lombok.RequiredArgsConstructor;
import ma.aabs.repair_management_system.admin.service.dto.ServerInfoDTO;
import ma.aabs.repair_management_system.owner.dao.repo.OwnerRepository;
import ma.aabs.repair_management_system.repairer.dao.repo.RepairerRepository;
import org.springframework.stereotype.Service;

@Service
@RequiredArgsConstructor
public class AdminService {

    private final OwnerRepository ownerRepository;
    private final RepairerRepository repairerRepository;

    public ServerInfoDTO getServerInfo() {
        Runtime runtime = Runtime.getRuntime();
        long total = runtime.totalMemory() / (1024 * 1024);
        long free = runtime.freeMemory() / (1024 * 1024);

        ServerInfoDTO info = new ServerInfoDTO();
        info.setJavaVersion(System.getProperty("java.version"));
        info.setOsName(System.getProperty("os.name"));
        info.setOsVersion(System.getProperty("os.version"));
        info.setOsArch(System.getProperty("os.arch"));
        info.setTotalMemoryMB(total);
        info.setFreeMemoryMB(free);
        info.setUsedMemoryMB(total - free);
        info.setAvailableProcessors(runtime.availableProcessors());
        info.setOwnerCount(ownerRepository.count());
        info.setRepairerCount(repairerRepository.count());

        return info;
    }
}
