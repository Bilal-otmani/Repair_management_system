package ma.aabs.repair_management_system.admin.service.dto;

import lombok.Data;

@Data
public class ServerInfoDTO {
    private String javaVersion;
    private String osName;
    private String osVersion;
    private String osArch;
    private long totalMemoryMB;
    private long freeMemoryMB;
    private long usedMemoryMB;
    private int availableProcessors;
    private long ownerCount;
    private long repairerCount;
}
