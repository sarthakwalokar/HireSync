package util;

import java.util.Properties;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import javax.mail.Authenticator;
import javax.mail.Message;
import javax.mail.PasswordAuthentication;
import javax.mail.Session;
import javax.mail.Transport;
import javax.mail.internet.InternetAddress;
import javax.mail.internet.MimeMessage;

/**
 * Asynchronous email notification utility for HireSync.
 */
public class EmailUtil {

    private static final String DEFAULT_FROM_EMAIL = "hiresynchq@gmail.com";
    private static final String DEFAULT_APP_PASSWORD = "oimc xbra flyt kaqx";

    private static final ExecutorService MAIL_EXECUTOR = Executors.newFixedThreadPool(2, r -> {
        Thread t = new Thread(r, "hiresync-mailer");
        t.setDaemon(true);
        return t;
    });

    public static void sendWelcomeEmail(String toEmail, String name) {
        if (toEmail == null || toEmail.trim().isEmpty()) {
            return;
        }
        String safeName = (name != null && !name.trim().isEmpty()) ? name.trim() : "User";
        String subject = "Welcome to HireSync";
        String body =
                "Hello " + safeName + ",\n\n" +
                "Welcome to HireSync!\n\n" +
                "We are delighted to have you as part of our growing community. " +
                "Your account has been created successfully, and you can now access the platform and explore its features.\n\n" +
                "HireSync is designed to connect talented professionals with the right opportunities while helping organizations find the right talent efficiently.\n\n" +
                "Thank you for choosing HireSync.\n\n" +
                "Best Regards,\n" +
                "Team HireSync\n" +
                "Connecting Talent with Opportunity";

        sendEmailAsync(toEmail, subject, body);
    }

    public static void sendApplicationStatusEmail(String toEmail, String candidateName, String jobTitle, String newStatus) {
        if (toEmail == null || toEmail.trim().isEmpty()) {
            return;
        }
        String safeName = (candidateName != null && !candidateName.trim().isEmpty()) ? candidateName.trim() : "Candidate";
        String safeTitle = (jobTitle != null && !jobTitle.trim().isEmpty()) ? jobTitle.trim() : "your applied position";
        String safeStatus = (newStatus != null && !newStatus.trim().isEmpty()) ? newStatus.trim() : "UPDATED";

        String subject = "HireSync Application Update: " + safeTitle;
        String body =
                "Hello " + safeName + ",\n\n" +
                "The status of your application for \"" + safeTitle + "\" has been updated to: " + safeStatus + ".\n\n" +
                "Log in to your HireSync dashboard to view the latest details.\n\n" +
                "Best Regards,\n" +
                "Team HireSync";

        sendEmailAsync(toEmail, subject, body);
    }

    public static void sendEmailAsync(String toEmail, String subject, String body) {
        MAIL_EXECUTOR.submit(() -> sendEmailSync(toEmail, subject, body));
    }

    private static void sendEmailSync(String toEmail, String subject, String body) {
        String fromEmail = getConfig("HIRESYNC_SMTP_USER", DEFAULT_FROM_EMAIL);
        String appPassword = getConfig("HIRESYNC_SMTP_PASS", DEFAULT_APP_PASSWORD);

        Properties props = new Properties();
        props.put("mail.smtp.host", "smtp.gmail.com");
        props.put("mail.smtp.port", "587");
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true");

        Session session = Session.getInstance(props, new Authenticator() {
            @Override
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(fromEmail, appPassword);
            }
        });

        try {
            Message message = new MimeMessage(session);
            message.setFrom(new InternetAddress(fromEmail, "HireSync"));
            message.setRecipients(Message.RecipientType.TO, InternetAddress.parse(toEmail));
            message.setSubject(subject);
            message.setText(body);
            Transport.send(message);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    private static String getConfig(String envKey, String fallback) {
        String value = System.getenv(envKey);
        return (value != null && !value.trim().isEmpty()) ? value.trim() : fallback;
    }
}
