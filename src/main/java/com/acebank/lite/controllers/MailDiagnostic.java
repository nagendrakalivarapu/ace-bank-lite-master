package com.acebank.lite.controllers;

import com.acebank.lite.util.ConfigKeys;
import com.acebank.lite.util.ConfigLoader;
import jakarta.mail.*;
import jakarta.mail.internet.InternetAddress;
import jakarta.mail.internet.MimeMessage;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.Properties;

/**
 * DIAGNOSTIC SERVLET – visit /test-mail in your browser.
 * Shows SMTP test result directly on screen.
 * REMOVE THIS FILE before deploying to production.
 */
@WebServlet("/test-mail")
public class MailDiagnostic extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws IOException {
        res.setContentType("text/html;charset=UTF-8");
        PrintWriter out = res.getWriter();

        String fromAddr = ConfigLoader.getProperty(ConfigKeys.MAIL_ADDR);
        String appPwd   = ConfigLoader.getProperty(ConfigKeys.MAIL_PWD);
        String toAddr   = req.getParameter("to");
        if (toAddr == null || toAddr.isBlank()) toAddr = fromAddr; // default: send to self

        out.println("<!DOCTYPE html><html><head><title>AceBank Mail Diagnostic</title>");
        out.println("<style>body{font-family:monospace;background:#0a1628;color:#fff;padding:40px;}");
        out.println(".ok{color:#4ade80;}.err{color:#f87171;}.info{color:#f5c518;}</style></head><body>");
        out.println("<h2 style='color:#f5c518'>📧 AceBank SMTP Diagnostic</h2><hr>");

        out.println("<p class='info'>Sender email  : <b>" + fromAddr + "</b></p>");
        out.println("<p class='info'>App pwd loaded: <b>" + (appPwd != null && !appPwd.isBlank() ? "YES (" + appPwd.length() + " chars)" : "NO / EMPTY") + "</b></p>");
        out.println("<p class='info'>Sending to    : <b>" + toAddr + "</b></p><hr>");

        if (fromAddr == null || fromAddr.isBlank() || appPwd == null || appPwd.isBlank()) {
            out.println("<p class='err'>❌ MISSING CREDENTIALS in application-dev.properties</p></body></html>");
            return;
        }

        StringBuilder smtpLog = new StringBuilder();
        try {
            Properties props = new Properties();
            props.put("mail.smtp.host",              "smtp.gmail.com");
            props.put("mail.smtp.port",              "587");
            props.put("mail.smtp.auth",              "true");
            props.put("mail.smtp.starttls.enable",   "true");
            props.put("mail.smtp.starttls.required", "true");
            props.put("mail.smtp.connectiontimeout", "10000");
            props.put("mail.smtp.timeout",           "10000");
            props.put("mail.smtp.writetimeout",      "10000");
            props.put("mail.smtp.ssl.trust",         "smtp.gmail.com");
            props.put("mail.smtp.ssl.protocols",     "TLSv1.2");

            final String user = fromAddr;
            final String pass = appPwd.trim();

            Session session = Session.getInstance(props, new Authenticator() {
                @Override
                protected PasswordAuthentication getPasswordAuthentication() {
                    return new PasswordAuthentication(user, pass);
                }
            });

            Message message = new MimeMessage(session);
            message.setFrom(new InternetAddress(user, "AceBank Support"));
            message.setRecipients(Message.RecipientType.TO, InternetAddress.parse(toAddr));
            message.setSubject("AceBank – SMTP Diagnostic Test");
            message.setText("This is a test email from AceBank SMTP diagnostic.\n\nIf you can read this, SMTP is working correctly!");

            Transport.send(message);

            out.println("<p class='ok' style='font-size:1.4em'>✅ EMAIL SENT SUCCESSFULLY to " + toAddr + "!</p>");
            out.println("<p class='ok'>Check your inbox (and spam folder).</p>");

        } catch (AuthenticationFailedException e) {
            out.println("<p class='err'>❌ AUTHENTICATION FAILED</p>");
            out.println("<pre class='err'>Error: " + e.getMessage() + "</pre>");
            out.println("<p class='info'>👉 FIX: Your Gmail App Password is wrong or expired.<br>");
            out.println("Go to <a href='https://myaccount.google.com/apppasswords' style='color:#f5c518' target='_blank'>myaccount.google.com/apppasswords</a><br>");
            out.println("Generate a NEW App Password for 'Mail' and update application-dev.properties</p>");
        } catch (MessagingException e) {
            out.println("<p class='err'>❌ SMTP CONNECTION FAILED</p>");
            out.println("<pre class='err'>Error: " + e.getClass().getSimpleName() + ": " + e.getMessage() + "</pre>");
            if (e.getMessage() != null && e.getMessage().contains("timeout")) {
                out.println("<p class='info'>👉 FIX: Network/firewall is blocking port 587. Try a different network.</p>");
            } else {
                out.println("<p class='info'>👉 Details: " + e.getMessage() + "</p>");
            }
        } catch (Exception e) {
            out.println("<p class='err'>❌ UNEXPECTED ERROR: " + e.getClass().getName() + "</p>");
            out.println("<pre class='err'>" + e.getMessage() + "</pre>");
        }

        out.println("<hr><p style='color:#94a3b8'>To send to a custom address: <code>/test-mail?to=yourmail@gmail.com</code></p>");
        out.println("</body></html>");
    }
}
