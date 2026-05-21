package ma.aabs.repair_management_system.repair.service.dto;

import lombok.*;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class DeviceNoteDTO {
    private String id;
    private String content;
    private LocalDateTime createdAt;

    public String getFormattedTime() {
        if (createdAt == null) return "";
        return createdAt.format(DateTimeFormatter.ofPattern("MMM dd, HH:mm"));
    }
}
