package com.smartparking.util;

import javax.mail.*;
import javax.mail.internet.*;
import java.util.Properties;

/**
 * EmailUtil – Sends booking confirmation emails via Gmail SMTP.
 *
 * CONFIGURATION:
 *   Set environment variables (or update the constants below) before deploying:
 *     MAIL_FROM    – Sender Gmail address  (e.g. parkmate27@gmail.com)
 *     MAIL_PASS    – Gmail App Password   (generate in Google → Security → App Passwords)
 *
 * NOTE: Gmail requires an App-Password when 2-Step-Verification is enabled.
 *       Go to: https://myaccount.google.com/apppasswords to generate one.
 */
public class EmailUtil {

    // ------------------------------------------------------------------ //
    //  CONFIGURATION  – override via environment variables or edit here  //
    // ------------------------------------------------------------------ //
    private static final String DEFAULT_FROM = "parkmate27@gmail.com";
    private static final String DEFAULT_PASS = System.getenv("MAIL_PASS") != null
            ? System.getenv("MAIL_PASS") : "";   // Set your Gmail App-Password here if needed

    private static final String FROM_ADDRESS =
            System.getenv("MAIL_FROM") != null ? System.getenv("MAIL_FROM") : DEFAULT_FROM;
    private static final String FROM_PASSWORD =
            System.getenv("MAIL_PASS") != null ? System.getenv("MAIL_PASS") : DEFAULT_PASS;

    // ------------------------------------------------------------------ //
    //  Send reservation confirmation email                                //
    // ------------------------------------------------------------------ //
    public static void sendReservationConfirmation(
            String toEmail,
            String userName,
            String reservationCode,
            String slotNumber,
            String parkingArea,
            String floor,
            String vehicleNumber,
            String vehicleType,
            String reservationDate,
            String startTime,
            String endTime) {

        if (FROM_PASSWORD == null || FROM_PASSWORD.trim().isEmpty()) {
            System.err.println("[EmailUtil] MAIL_PASS not set – skipping confirmation email.");
            return;
        }

        try {
            Session session = buildSession();
            Message msg = new MimeMessage(session);
            msg.setFrom(new InternetAddress(FROM_ADDRESS, "ParkMate"));
            msg.setRecipients(Message.RecipientType.TO, InternetAddress.parse(toEmail));
            msg.setSubject("✅ ParkMate – Reservation Confirmed: " + reservationCode);
            msg.setContent(buildHtml(
                    userName, reservationCode, slotNumber, parkingArea, floor,
                    vehicleNumber, vehicleType, reservationDate, startTime, endTime
            ), "text/html; charset=UTF-8");

            Transport.send(msg);
            System.out.println("[EmailUtil] Confirmation email sent to " + toEmail);

        } catch (Exception e) {
            // Email failure must NOT crash the reservation – just log it
            System.err.println("[EmailUtil] Failed to send email to " + toEmail + ": " + e.getMessage());
        }
    }

    // ------------------------------------------------------------------ //
    //  Build Gmail SMTP session                                           //
    // ------------------------------------------------------------------ //
    private static Session buildSession() {
        Properties props = new Properties();
        props.put("mail.smtp.host", "smtp.gmail.com");
        props.put("mail.smtp.port", "587");
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true");
        props.put("mail.smtp.starttls.required", "true");
        props.put("mail.smtp.ssl.trust", "smtp.gmail.com");

        return Session.getInstance(props, new Authenticator() {
            @Override
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(FROM_ADDRESS, FROM_PASSWORD);
            }
        });
    }

    // ------------------------------------------------------------------ //
    //  HTML email template                                                //
    // ------------------------------------------------------------------ //
    private static String buildHtml(
            String userName,
            String reservationCode,
            String slotNumber,
            String parkingArea,
            String floor,
            String vehicleNumber,
            String vehicleType,
            String reservationDate,
            String startTime,
            String endTime) {

        return "<!DOCTYPE html>" +
            "<html><head><meta charset='UTF-8'><title>Reservation Confirmed</title></head>" +
            "<body style='margin:0;padding:0;background:#0f172a;font-family:Arial,sans-serif;'>" +
            "<table width='100%' cellpadding='0' cellspacing='0' style='background:#0f172a;'>" +
            "<tr><td align='center' style='padding:40px 20px;'>" +
            "<table width='600' cellpadding='0' cellspacing='0' style='background:#1e293b;border-radius:12px;overflow:hidden;border:1px solid #334155;'>" +

            // Header
            "<tr><td style='background:linear-gradient(135deg,#0ea5e9,#6366f1);padding:32px 40px;text-align:center;'>" +
            "<div style='font-size:28px;font-weight:bold;color:#fff;letter-spacing:1px;'>🅿 ParkMate</div>" +
            "<div style='color:rgba(255,255,255,0.85);font-size:14px;margin-top:6px;'>Smart Parking Reservation System</div>" +
            "</td></tr>" +

            // Success badge
            "<tr><td style='padding:32px 40px 0;text-align:center;'>" +
            "<div style='display:inline-block;background:#10b981;color:#fff;border-radius:50px;padding:8px 24px;font-size:14px;font-weight:bold;'>" +
            "✅ Booking Confirmed!" +
            "</div>" +
            "<h2 style='color:#f8fafc;font-size:22px;margin:16px 0 4px;'>Hi " + escapeHtml(userName) + ",</h2>" +
            "<p style='color:#94a3b8;font-size:14px;margin:0 0 24px;'>" +
            "Your parking slot has been successfully reserved. Please find your booking details below." +
            "</p></td></tr>" +

            // Reservation code highlight
            "<tr><td style='padding:0 40px;'>" +
            "<div style='background:#0f172a;border:2px solid #0ea5e9;border-radius:8px;padding:16px 24px;text-align:center;margin-bottom:24px;'>" +
            "<div style='color:#94a3b8;font-size:12px;letter-spacing:2px;text-transform:uppercase;margin-bottom:4px;'>Reservation Code</div>" +
            "<div style='color:#0ea5e9;font-size:28px;font-weight:bold;letter-spacing:3px;'>" + escapeHtml(reservationCode) + "</div>" +
            "</div></td></tr>" +

            // Booking details table
            "<tr><td style='padding:0 40px 32px;'>" +
            "<table width='100%' cellpadding='0' cellspacing='0' style='background:#0f172a;border-radius:8px;border:1px solid #334155;overflow:hidden;'>" +
            buildDetailRow("📍 Parking Slot", slotNumber) +
            buildDetailRow("🏢 Location", parkingArea + " – " + floor) +
            buildDetailRow("🚗 Vehicle", vehicleNumber + " (" + vehicleType + ")") +
            buildDetailRow("📅 Date", reservationDate) +
            buildDetailRow("⏰ Time", startTime + " – " + endTime) +
            "</table></td></tr>" +

            // Footer note
            "<tr><td style='padding:0 40px 32px;'>" +
            "<div style='background:#1e293b;border-left:4px solid #f59e0b;border-radius:4px;padding:12px 16px;'>" +
            "<p style='color:#fbbf24;font-size:13px;font-weight:bold;margin:0 0 4px;'>⚠️ Important</p>" +
            "<p style='color:#94a3b8;font-size:13px;margin:0;'>" +
            "Please arrive at your reserved slot on time. Late arrivals beyond the booking window may result in automatic cancellation." +
            "</p></div></td></tr>" +

            // Contact info
            "<tr><td style='background:#0f172a;padding:24px 40px;text-align:center;border-top:1px solid #334155;'>" +
            "<p style='color:#64748b;font-size:12px;margin:0 0 8px;'>Need help? Contact ParkMate Support</p>" +
            "<p style='margin:0;'>" +
            "<a href='tel:9150073691' style='color:#0ea5e9;text-decoration:none;font-size:13px;'>📞 9150073691</a>" +
            "<span style='color:#334155;margin:0 12px;'>|</span>" +
            "<a href='mailto:parkmate27@gmail.com' style='color:#0ea5e9;text-decoration:none;font-size:13px;'>✉️ parkmate27@gmail.com</a>" +
            "</p>" +
            "<p style='color:#334155;font-size:11px;margin:16px 0 0;'>© " + java.time.Year.now().getValue() + " ParkMate. All rights reserved.</p>" +
            "</td></tr>" +

            "</table></td></tr></table></body></html>";
    }

    private static String buildDetailRow(String label, String value) {
        return "<tr>" +
            "<td style='padding:12px 20px;color:#94a3b8;font-size:13px;border-bottom:1px solid #1e293b;width:40%;'>" + label + "</td>" +
            "<td style='padding:12px 20px;color:#f8fafc;font-size:13px;font-weight:600;border-bottom:1px solid #1e293b;'>" + escapeHtml(value != null ? value : "-") + "</td>" +
            "</tr>";
    }

    private static String escapeHtml(String s) {
        if (s == null) return "";
        return s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")
                .replace("\"", "&quot;").replace("'", "&#39;");
    }
}
