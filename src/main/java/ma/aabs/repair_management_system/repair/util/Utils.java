package ma.aabs.repair_management_system.repair.util;

import java.security.SecureRandom;

public class Utils {
    private static final String CHARS = "ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
    private static final SecureRandom RANDOM = new SecureRandom();

    public static String generateTrackingCode() {
        StringBuilder sb = new StringBuilder("RMS-");
        for (int i = 0; i < 8; i++) {
            sb.append(CHARS.charAt(RANDOM.nextInt(CHARS.length())));
        }
        return sb.toString();
    }
}
