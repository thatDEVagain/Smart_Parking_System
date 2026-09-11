package com.smartparking.controller;

import com.smartparking.dao.ParkingSlotDAO;
import com.smartparking.dao.ReservationDAO;
import com.smartparking.dao.UserDAO;
import com.smartparking.model.DashboardStats;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.Map;

@WebServlet("/admin/reports")
public class ReportServlet extends HttpServlet {

    private final ReservationDAO reservationDAO = new ReservationDAO();
    private final ParkingSlotDAO slotDAO = new ParkingSlotDAO();
    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        DashboardStats stats = reservationDAO.getDashboardStats();
        Map<String, Integer> weeklyTrends = reservationDAO.getWeeklyTrends();
        Map<String, Integer> vehicleTypes = reservationDAO.getVehicleTypeDistribution();

        req.setAttribute("stats", stats);
        req.setAttribute("weeklyTrends", weeklyTrends);
        req.setAttribute("vehicleTypes", vehicleTypes);
        req.setAttribute("totalUsers", userDAO.countUsers());
        req.setAttribute("totalSlots", slotDAO.getTotalSlots());

        req.getRequestDispatcher("/reports.jsp").forward(req, resp);
    }
}
