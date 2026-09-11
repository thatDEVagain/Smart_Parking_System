package com.smartparking.controller;

import com.smartparking.dao.ParkingSlotDAO;
import com.smartparking.dao.ReservationDAO;
import com.smartparking.model.ParkingSlot;
import com.smartparking.model.Reservation;
import com.smartparking.model.User;
import com.smartparking.util.DateTimeUtil;
import com.smartparking.util.EmailUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.Date;
import java.sql.SQLException;
import java.sql.Time;
import java.util.List;

@WebServlet(urlPatterns = {
        "/reserve",
        "/reservation/confirm",
        "/reservation/confirmation",
        "/reservation/status",
        "/reservation/history",
        "/reservation/cancel"
})
public class ReservationServlet extends HttpServlet {

    private final ReservationDAO reservationDAO = new ReservationDAO();
    private final ParkingSlotDAO slotDAO = new ParkingSlotDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String path = req.getServletPath();
        HttpSession session = req.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("user") : null;

        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp?error=unauthorized");
            return;
        }

        switch (path) {
            case "/reservation/confirmation":
                String code = req.getParameter("code");
                if (code != null && !code.trim().isEmpty()) {
                    Reservation res = reservationDAO.getByCode(code.trim());
                    if (res != null) {
                        req.setAttribute("reservation", res);
                        req.getRequestDispatcher("/reservation-confirmation.jsp").forward(req, resp);
                        return;
                    }
                }
                resp.sendRedirect(req.getContextPath() + "/user-dashboard.jsp");
                break;

            case "/reservation/status":
                List<Reservation> userResList = reservationDAO.getUserReservations(user.getId());
                req.setAttribute("reservations", userResList);
                req.getRequestDispatcher("/reservation-status.jsp").forward(req, resp);
                break;

            case "/reservation/history":
                List<Reservation> historyList = reservationDAO.getUserReservations(user.getId());
                req.setAttribute("reservations", historyList);
                req.getRequestDispatcher("/booking-history.jsp").forward(req, resp);
                break;

            case "/reserve":
            default:
                String slotIdParam = req.getParameter("slotId");
                if (slotIdParam != null && !slotIdParam.trim().isEmpty()) {
                    try {
                        int slotId = Integer.parseInt(slotIdParam.trim());
                        ParkingSlot slot = slotDAO.findById(slotId);
                        req.setAttribute("slot", slot);
                    } catch (NumberFormatException ignored) {}
                }
                req.setAttribute("allSlots", slotDAO.getAvailableSlots());
                req.getRequestDispatcher("/reserve-slot.jsp").forward(req, resp);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String path = req.getServletPath();
        HttpSession session = req.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("user") : null;

        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp?error=unauthorized");
            return;
        }

        if ("/reservation/cancel".equals(path)) {
            handleCancel(req, resp, user);
            return;
        }

        // Process new reservation
        String slotIdStr = req.getParameter("slotId");
        String vehicleNumber = req.getParameter("vehicleNumber");
        String vehicleType = req.getParameter("vehicleType");
        String dateStr = req.getParameter("reservationDate");
        String startTimeStr = req.getParameter("startTime");
        String endTimeStr = req.getParameter("endTime");
        String notes = req.getParameter("notes");

        if (isEmpty(slotIdStr) || isEmpty(vehicleNumber) || isEmpty(vehicleType) ||
                isEmpty(dateStr) || isEmpty(startTimeStr) || isEmpty(endTimeStr)) {
            req.setAttribute("error", "All fields are required. Please verify all details.");
            reloadReserveForm(req, resp, slotIdStr);
            return;
        }

        int slotId;
        try {
            slotId = Integer.parseInt(slotIdStr.trim());
        } catch (NumberFormatException e) {
            req.setAttribute("error", "Invalid slot selection.");
            reloadReserveForm(req, resp, null);
            return;
        }

        ParkingSlot slot = slotDAO.findById(slotId);
        if (slot == null) {
            req.setAttribute("error", "Selected parking slot does not exist.");
            reloadReserveForm(req, resp, null);
            return;
        }

        if ("Maintenance".equalsIgnoreCase(slot.getStatus())) {
            req.setAttribute("error", "Slot " + slot.getSlotNumber() + " is currently undergoing maintenance.");
            reloadReserveForm(req, resp, slotIdStr);
            return;
        }

        Date resDate = DateTimeUtil.parseDate(dateStr);
        Time startTime = DateTimeUtil.parseTime(startTimeStr);
        Time endTime = DateTimeUtil.parseTime(endTimeStr);

        if (resDate == null || startTime == null || endTime == null) {
            req.setAttribute("error", "Invalid date or time format.");
            reloadReserveForm(req, resp, slotIdStr);
            return;
        }

        // End time must be after start time
        if (!endTime.after(startTime)) {
            req.setAttribute("error", "End time must be after start time.");
            reloadReserveForm(req, resp, slotIdStr);
            return;
        }

        // Past booking prevention
        if (DateTimeUtil.isPastTime(resDate, startTime)) {
            req.setAttribute("error", "Cannot reserve for a time in the past. Please select an upcoming time.");
            reloadReserveForm(req, resp, slotIdStr);
            return;
        }

        // Populate reservation entity
        Reservation res = new Reservation();
        res.setUserId(user.getId());
        res.setSlotId(slot.getId());
        res.setVehicleNumber(vehicleNumber.trim().toUpperCase());
        res.setVehicleType(vehicleType.trim());
        res.setReservationDate(resDate);
        res.setStartTime(startTime);
        res.setEndTime(endTime);
        res.setStatus("Confirmed");
        res.setNotes(notes != null ? notes.trim() : "");

        try {
            String result = reservationDAO.createReservationWithLock(res);

            if ("SUCCESS".equals(result)) {
                req.getSession().setAttribute("successMessage", "Reservation successful! Reservation ID: " + res.getReservationCode());

                // Send booking confirmation email asynchronously
                final String toEmail = user.getEmail();
                final String userName = user.getName();
                final String resCode  = res.getReservationCode();
                final String slotNum  = slot.getSlotNumber();
                final String area     = slot.getParkingArea();
                final String flr      = slot.getFloor();
                final String vehNum   = res.getVehicleNumber();
                final String vehType  = res.getVehicleType();
                final String emailDate = dateStr;
                final String sTime    = startTimeStr;
                final String eTime    = endTimeStr;
                new Thread(() -> EmailUtil.sendReservationConfirmation(
                        toEmail, userName, resCode, slotNum, area, flr,
                        vehNum, vehType, emailDate, sTime, eTime
                )).start();

                resp.sendRedirect(req.getContextPath() + "/reservation/confirmation?code=" + res.getReservationCode());
            } else if ("TIME_CONFLICT".equals(result)) {
                req.setAttribute("error", "Booking Conflict: Slot " + slot.getSlotNumber() +
                        " is already reserved during " + startTimeStr + " - " + endTimeStr +
                        " on " + dateStr + ". Please choose another slot or time slot.");
                reloadReserveForm(req, resp, slotIdStr);
            } else if ("SLOT_MAINTENANCE".equals(result)) {
                req.setAttribute("error", "Slot " + slot.getSlotNumber() + " is under maintenance.");
                reloadReserveForm(req, resp, slotIdStr);
            } else {
                req.setAttribute("error", "Unable to complete reservation. Please try again.");
                reloadReserveForm(req, resp, slotIdStr);
            }
        } catch (SQLException e) {
            req.setAttribute("error", "Database transaction error: " + e.getMessage());
            reloadReserveForm(req, resp, slotIdStr);
        }
    }

    private void handleCancel(HttpServletRequest req, HttpServletResponse resp, User user) throws IOException {
        String resIdStr = req.getParameter("id");
        if (resIdStr != null) {
            try {
                int resId = Integer.parseInt(resIdStr.trim());
                boolean cancelled = reservationDAO.cancelReservation(resId, user.getId(), false);
                if (cancelled) {
                    req.getSession().setAttribute("successMessage", "Reservation cancelled successfully.");
                } else {
                    req.getSession().setAttribute("errorMessage", "Failed to cancel reservation. It may already be completed or cancelled.");
                }
            } catch (NumberFormatException ignored) {}
        }
        resp.sendRedirect(req.getContextPath() + "/reservation/status");
    }

    private void reloadReserveForm(HttpServletRequest req, HttpServletResponse resp, String slotIdStr)
            throws ServletException, IOException {
        if (slotIdStr != null) {
            try {
                int slotId = Integer.parseInt(slotIdStr.trim());
                req.setAttribute("slot", slotDAO.findById(slotId));
            } catch (NumberFormatException ignored) {}
        }
        req.setAttribute("allSlots", slotDAO.getAvailableSlots());
        req.getRequestDispatcher("/reserve-slot.jsp").forward(req, resp);
    }

    private boolean isEmpty(String s) {
        return s == null || s.trim().isEmpty();
    }
}
