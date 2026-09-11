package com.smartparking.controller;

import com.smartparking.dao.ParkingSlotDAO;
import com.smartparking.dao.ReservationDAO;
import com.smartparking.dao.UserDAO;
import com.smartparking.model.DashboardStats;
import com.smartparking.model.Reservation;
import com.smartparking.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet(urlPatterns = {
        "/admin/dashboard",
        "/admin/reservations",
        "/admin/reservation-status",
        "/admin/users"
})
public class AdminServlet extends HttpServlet {

    private final ReservationDAO reservationDAO = new ReservationDAO();
    private final ParkingSlotDAO slotDAO = new ParkingSlotDAO();
    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String path = req.getServletPath();

        switch (path) {
            case "/admin/reservations":
                String status = req.getParameter("status");
                String date = req.getParameter("date");
                String search = req.getParameter("search");
                List<Reservation> resList = reservationDAO.getAllReservations(status, date, search);
                req.setAttribute("reservations", resList);
                req.setAttribute("selectedStatus", status);
                req.setAttribute("selectedDate", date);
                req.setAttribute("searchKeyword", search);
                req.getRequestDispatcher("/reservations.jsp").forward(req, resp);
                break;

            case "/admin/users":
                List<User> userList = userDAO.getAllUsers();
                req.setAttribute("users", userList);
                req.getRequestDispatcher("/users.jsp").forward(req, resp);
                break;

            case "/admin/dashboard":
            default:
                DashboardStats stats = reservationDAO.getDashboardStats();
                List<Reservation> recentReservations = reservationDAO.getAllReservations(null, null, null);
                if (recentReservations.size() > 8) {
                    recentReservations = recentReservations.subList(0, 8);
                }
                req.setAttribute("stats", stats);
                req.setAttribute("recentReservations", recentReservations);
                req.getRequestDispatcher("/admin-dashboard.jsp").forward(req, resp);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String path = req.getServletPath();

        if ("/admin/reservation-status".equals(path)) {
            String resIdStr = req.getParameter("id");
            String newStatus = req.getParameter("status");

            if (resIdStr != null && newStatus != null) {
                try {
                    int resId = Integer.parseInt(resIdStr.trim());
                    boolean ok = reservationDAO.updateStatus(resId, newStatus.trim());
                    if (ok) {
                        req.getSession().setAttribute("successMessage", "Reservation status changed to " + newStatus + ".");
                    } else {
                        req.getSession().setAttribute("errorMessage", "Failed to update status.");
                    }
                } catch (NumberFormatException ignored) {}
            }
            resp.sendRedirect(req.getContextPath() + "/admin/reservations");
        } else {
            resp.sendRedirect(req.getContextPath() + "/admin/dashboard");
        }
    }
}
