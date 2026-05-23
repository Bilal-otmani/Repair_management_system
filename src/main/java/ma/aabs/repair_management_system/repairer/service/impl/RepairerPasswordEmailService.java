package ma.aabs.repair_management_system.repairer.service.impl;

import ma.aabs.repair_management_system.repairer.dao.entities.Repairer;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.mail.SimpleMailMessage;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.stereotype.Service;

@Service
public class RepairerPasswordEmailService {

    private final JavaMailSender mailSender;

    @Value("${app.base.url}")
    private String baseUrl;

    public RepairerPasswordEmailService(JavaMailSender mailSender) {
        this.mailSender = mailSender;
    }

    public void sendGeneratedPassword(Repairer repairer, String generatedPassword) {
        String storesLine = repairer.getStores() == null || repairer.getStores().isEmpty()
                ? ""
                : "Magasins assignés : " + repairer.getStores().stream()
                .map(store -> store.getName())
                .reduce((first, second) -> first + ", " + second)
                .orElse("") + "\n";

        SimpleMailMessage message = new SimpleMailMessage();
        message.setTo(repairer.getEmail());
        message.setSubject("Votre compte réparateur - Repair Management System");
        message.setText(
                "Bonjour " + repairer.getFirstName() + ",\n\n" +
                        "Votre compte réparateur a été créé.\n\n" +
                        "Nom d'utilisateur : " + repairer.getUsername() + "\n" +
                        "Mot de passe temporaire : " + generatedPassword + "\n" +
                        storesLine +
                        "Lien de connexion : " + baseUrl + "/login\n\n" +
                        "Lors de votre première connexion, vous devrez changer ce mot de passe.\n\n" +
                        "Cordialement,\n" +
                        "L'équipe Repair Management System"
        );

        mailSender.send(message);
    }
}
