
package util;

import java.io.InputStream;
import java.util.Properties;

import jakarta.mail.Authenticator;
import jakarta.mail.Message;
import jakarta.mail.PasswordAuthentication;
import jakarta.mail.Session;
import jakarta.mail.Transport;
import jakarta.mail.internet.InternetAddress;
import jakarta.mail.internet.MimeMessage;

public class EmailUtil {

    public static void sendOTP(String email, String otp)
            throws Exception {

        // Load Gmail configuration
        Properties config = new Properties();

        try (InputStream input =
                EmailUtil.class.getClassLoader()
                .getResourceAsStream("email.properties")) {

            if (input == null) {
                throw new Exception(
                    "email.properties file not found"
                );
            }

            config.load(input);
        }

        String username = config.getProperty("mail.username");
        String appPassword =
                config.getProperty("mail.appPassword");

        if (username == null || appPassword == null
                || username.trim().isEmpty()
                || appPassword.trim().isEmpty()) {

            throw new Exception(
                "Gmail username or app password is missing"
            );
        }

        // Gmail SMTP configuration
        Properties mailProperties = new Properties();

        mailProperties.put(
            "mail.smtp.host",
            "smtp.gmail.com"
        );

        mailProperties.put(
            "mail.smtp.port",
            "587"
        );

        mailProperties.put(
            "mail.smtp.auth",
            "true"
        );

        mailProperties.put(
            "mail.smtp.starttls.enable",
            "true"
        );

        // Create authenticated mail session
        Session session = Session.getInstance(
            mailProperties,
            new Authenticator() {

                @Override
                protected PasswordAuthentication
                        getPasswordAuthentication() {

                    return new PasswordAuthentication(
                        username,
                        appPassword
                    );
                }
            }
        );

        // Create email message
        MimeMessage message = new MimeMessage(session);

        message.setFrom(
            new InternetAddress(username)
        );

        message.setRecipients(
            Message.RecipientType.TO,
            InternetAddress.parse(email)
        );

        message.setSubject(
            "Password Reset OTP - Expense Tracker"
        );

        message.setText(
            "Hello,\n\n"
            + "Your password reset OTP is: " + otp
            + "\n\n"
            + "This OTP is valid for 5 minutes."
            + "\n\n"
            + "If you did not request a password reset, "
            + "please ignore this email."
            + "\n\n"
            + "Personal Expense Tracker"
        );

        // Send email
        Transport.send(message);
    }
}
