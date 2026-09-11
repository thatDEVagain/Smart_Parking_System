package com.smartparking.util;

import java.sql.Date;
import java.sql.Time;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.time.LocalDate;
import java.time.LocalTime;
import java.time.format.DateTimeFormatter;

public class DateTimeUtil {

    private static final SimpleDateFormat DATE_FORMAT = new SimpleDateFormat("yyyy-MM-dd");
    private static final SimpleDateFormat TIME_FORMAT = new SimpleDateFormat("HH:mm");
    private static final SimpleDateFormat DISPLAY_DATE_FORMAT = new SimpleDateFormat("MMM dd, yyyy");
    private static final SimpleDateFormat DISPLAY_TIME_FORMAT = new SimpleDateFormat("hh:mm a");

    public static Date parseDate(String dateStr) {
        if (dateStr == null || dateStr.trim().isEmpty()) return null;
        try {
            java.util.Date parsed = DATE_FORMAT.parse(dateStr.trim());
            return new Date(parsed.getTime());
        } catch (ParseException e) {
            return null;
        }
    }

    public static Time parseTime(String timeStr) {
        if (timeStr == null || timeStr.trim().isEmpty()) return null;
        try {
            String clean = timeStr.trim();
            if (clean.length() == 5) {
                clean += ":00";
            }
            return Time.valueOf(clean);
        } catch (IllegalArgumentException e) {
            return null;
        }
    }

    public static String formatDate(Date date) {
        if (date == null) return "-";
        return DISPLAY_DATE_FORMAT.format(date);
    }

    public static String formatTime(Time time) {
        if (time == null) return "-";
        return DISPLAY_TIME_FORMAT.format(time);
    }

    public static String formatHtmlDate(Date date) {
        if (date == null) return "";
        return DATE_FORMAT.format(date);
    }

    public static String formatHtmlTime(Time time) {
        if (time == null) return "";
        return TIME_FORMAT.format(time);
    }

    public static boolean isPastTime(Date date, Time startTime) {
        if (date == null || startTime == null) return false;
        LocalDate today = LocalDate.now();
        LocalDate bookingDate = date.toLocalDate();
        if (bookingDate.isBefore(today)) {
            return true;
        }
        if (bookingDate.isEqual(today)) {
            LocalTime now = LocalTime.now();
            LocalTime start = startTime.toLocalTime();
            return start.isBefore(now);
        }
        return false;
    }
}
