package com.smartparking.controller;

import com.smartparking.dao.ParkingSlotDAO;
import com.smartparking.model.ParkingSlot;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet(urlPatterns = {"/slots", "/admin/slots"})
public class ParkingSlotServlet extends HttpServlet {

    private final ParkingSlotDAO slotDAO = new ParkingSlotDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        if (action == null) action = "list";

        String path = req.getServletPath();
        boolean isAdmin = path.startsWith("/admin");

        switch (action) {
            case "edit":
                if (!isAdmin) {
                    resp.sendRedirect(req.getContextPath() + "/admin-login.jsp");
                    return;
                }
                int slotId = Integer.parseInt(req.getParameter("id"));
                ParkingSlot slot = slotDAO.findById(slotId);
                req.setAttribute("slot", slot);
                req.getRequestDispatcher("/edit-slot.jsp").forward(req, resp);
                break;

            case "delete":
                if (!isAdmin) {
                    resp.sendRedirect(req.getContextPath() + "/admin-login.jsp");
                    return;
                }
                handleDelete(req, resp);
                break;

            case "list":
            default:
                String area = req.getParameter("area");
                String floor = req.getParameter("floor");
                String vehicleType = req.getParameter("vehicleType");
                String slotType = req.getParameter("slotType");
                String status = req.getParameter("status");

                // If user view, default to Available slots unless they specifically filter
                if (!isAdmin && (status == null || status.trim().isEmpty())) {
                    status = "Available";
                }

                List<ParkingSlot> slots = slotDAO.filterSlots(area, floor, vehicleType, slotType, status);
                req.setAttribute("slots", slots);
                req.setAttribute("floors", slotDAO.getAllFloors());
                req.setAttribute("areas", slotDAO.getAllAreas());
                req.setAttribute("selectedArea", area);
                req.setAttribute("selectedFloor", floor);
                req.setAttribute("selectedVehicleType", vehicleType);
                req.setAttribute("selectedSlotType", slotType);
                req.setAttribute("selectedStatus", status);

                if (isAdmin) {
                    req.getRequestDispatcher("/manage-slots.jsp").forward(req, resp);
                } else {
                    req.getRequestDispatcher("/available-slots.jsp").forward(req, resp);
                }
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        if (action == null) action = "save";

        switch (action) {
            case "add":
                handleAdd(req, resp);
                break;
            case "update":
                handleUpdate(req, resp);
                break;
            case "updateStatus":
                handleUpdateStatus(req, resp);
                break;
            default:
                resp.sendRedirect(req.getContextPath() + "/admin/slots");
                break;
        }
    }

    private void handleAdd(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String slotNumber = req.getParameter("slotNumber");
        String parkingArea = req.getParameter("parkingArea");
        String floor = req.getParameter("floor");
        String vehicleType = req.getParameter("vehicleType");
        String slotType = req.getParameter("slotType");
        String status = req.getParameter("status");
        String description = req.getParameter("description");

        if (slotNumber == null || slotNumber.trim().isEmpty()) {
            req.setAttribute("error", "Slot number is required.");
            req.getRequestDispatcher("/add-slot.jsp").forward(req, resp);
            return;
        }

        slotNumber = slotNumber.trim().toUpperCase();

        if (slotDAO.findBySlotNumber(slotNumber) != null) {
            req.setAttribute("error", "Slot Number " + slotNumber + " already exists. Please choose a unique slot ID.");
            req.setAttribute("slotNumber", slotNumber);
            req.setAttribute("parkingArea", parkingArea);
            req.setAttribute("floor", floor);
            req.setAttribute("vehicleType", vehicleType);
            req.setAttribute("slotType", slotType);
            req.setAttribute("status", status);
            req.setAttribute("description", description);
            req.getRequestDispatcher("/add-slot.jsp").forward(req, resp);
            return;
        }

        ParkingSlot newSlot = new ParkingSlot(slotNumber, parkingArea, floor, vehicleType, slotType, status, description);
        boolean created = slotDAO.addSlot(newSlot);

        if (created) {
            req.getSession().setAttribute("successMessage", "Parking Slot " + slotNumber + " added successfully!");
            resp.sendRedirect(req.getContextPath() + "/admin/slots");
        } else {
            req.setAttribute("error", "Failed to add parking slot. Please try again.");
            req.getRequestDispatcher("/add-slot.jsp").forward(req, resp);
        }
    }

    private void handleUpdate(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        int id = Integer.parseInt(req.getParameter("id"));
        String parkingArea = req.getParameter("parkingArea");
        String floor = req.getParameter("floor");
        String vehicleType = req.getParameter("vehicleType");
        String slotType = req.getParameter("slotType");
        String status = req.getParameter("status");
        String description = req.getParameter("description");

        ParkingSlot slot = slotDAO.findById(id);
        if (slot != null) {
            slot.setParkingArea(parkingArea);
            slot.setFloor(floor);
            slot.setVehicleType(vehicleType);
            slot.setSlotType(slotType);
            slot.setStatus(status);
            slot.setDescription(description);

            boolean updated = slotDAO.updateSlot(slot);
            if (updated) {
                req.getSession().setAttribute("successMessage", "Slot " + slot.getSlotNumber() + " updated successfully!");
            } else {
                req.getSession().setAttribute("errorMessage", "Failed to update slot.");
            }
        }
        resp.sendRedirect(req.getContextPath() + "/admin/slots");
    }

    private void handleDelete(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        int id = Integer.parseInt(req.getParameter("id"));
        if (slotDAO.hasActiveReservations(id)) {
            req.getSession().setAttribute("errorMessage", "Cannot delete this slot! It is currently linked to active/upcoming reservations.");
        } else {
            boolean deleted = slotDAO.deleteSlot(id);
            if (deleted) {
                req.getSession().setAttribute("successMessage", "Parking slot deleted successfully.");
            } else {
                req.getSession().setAttribute("errorMessage", "Failed to delete parking slot.");
            }
        }
        resp.sendRedirect(req.getContextPath() + "/admin/slots");
    }

    private void handleUpdateStatus(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        int slotId = Integer.parseInt(req.getParameter("id"));
        String status = req.getParameter("status");
        slotDAO.updateStatus(slotId, status);
        req.getSession().setAttribute("successMessage", "Slot status updated to " + status + ".");
        resp.sendRedirect(req.getContextPath() + "/admin/slots");
    }
}
