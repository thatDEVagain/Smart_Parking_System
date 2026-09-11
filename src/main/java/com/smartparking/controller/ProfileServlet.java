package com.smartparking.controller;

import com.smartparking.dao.UserDAO;
import com.smartparking.model.User;
import com.smartparking.util.PasswordUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/profile")
public class ProfileServlet extends HttpServlet {

    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        User sessionUser = (session != null) ? (User) session.getAttribute("user") : null;

        if (sessionUser == null) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp?error=unauthorized");
            return;
        }

        // Fresh fetch from database
        User user = userDAO.findById(sessionUser.getId());
        req.setAttribute("user", user);
        req.getRequestDispatcher("/profile.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        User sessionUser = (session != null) ? (User) session.getAttribute("user") : null;

        if (sessionUser == null) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp?error=unauthorized");
            return;
        }

        String action = req.getParameter("action");

        if ("changePassword".equals(action)) {
            handleChangePassword(req, resp, sessionUser);
        } else {
            handleUpdateProfile(req, resp, sessionUser);
        }
    }

    private void handleUpdateProfile(HttpServletRequest req, HttpServletResponse resp, User sessionUser)
            throws ServletException, IOException {
        String name = req.getParameter("name");
        String email = req.getParameter("email");
        String phone = req.getParameter("phone");
        String vehicleNumber = req.getParameter("vehicleNumber");
        String vehicleType = req.getParameter("vehicleType");

        if (name == null || email == null || phone == null || vehicleNumber == null || vehicleType == null ||
                name.trim().isEmpty() || email.trim().isEmpty() || phone.trim().isEmpty() ||
                vehicleNumber.trim().isEmpty() || vehicleType.trim().isEmpty()) {
            req.setAttribute("error", "All fields are required.");
            req.setAttribute("user", sessionUser);
            req.getRequestDispatcher("/profile.jsp").forward(req, resp);
            return;
        }

        name = name.trim();
        email = email.trim().toLowerCase();
        phone = phone.trim();
        vehicleNumber = vehicleNumber.trim().toUpperCase();
        vehicleType = vehicleType.trim();

        if (userDAO.isEmailTaken(email, sessionUser.getId())) {
            req.setAttribute("error", "This email address is already in use by another account.");
            req.setAttribute("user", sessionUser);
            req.getRequestDispatcher("/profile.jsp").forward(req, resp);
            return;
        }

        sessionUser.setName(name);
        sessionUser.setEmail(email);
        sessionUser.setPhone(phone);
        sessionUser.setVehicleNumber(vehicleNumber);
        sessionUser.setVehicleType(vehicleType);

        boolean updated = userDAO.updateProfile(sessionUser);
        if (updated) {
            req.getSession().setAttribute("user", sessionUser);
            req.getSession().setAttribute("successMessage", "Profile updated successfully!");
        } else {
            req.getSession().setAttribute("errorMessage", "Failed to update profile.");
        }
        resp.sendRedirect(req.getContextPath() + "/profile");
    }

    private void handleChangePassword(HttpServletRequest req, HttpServletResponse resp, User sessionUser)
            throws ServletException, IOException {
        String currentPassword = req.getParameter("currentPassword");
        String newPassword = req.getParameter("newPassword");
        String confirmPassword = req.getParameter("confirmPassword");

        User userFromDb = userDAO.findById(sessionUser.getId());

        if (currentPassword == null || newPassword == null || confirmPassword == null ||
                currentPassword.trim().isEmpty() || newPassword.trim().isEmpty()) {
            req.setAttribute("error", "Please fill in all password fields.");
            req.setAttribute("user", userFromDb);
            req.getRequestDispatcher("/profile.jsp").forward(req, resp);
            return;
        }

        if (!PasswordUtil.verifyPassword(currentPassword, userFromDb.getPassword())) {
            req.setAttribute("error", "Current password does not match our records.");
            req.setAttribute("user", userFromDb);
            req.getRequestDispatcher("/profile.jsp").forward(req, resp);
            return;
        }

        if (!newPassword.equals(confirmPassword)) {
            req.setAttribute("error", "New passwords do not match.");
            req.setAttribute("user", userFromDb);
            req.getRequestDispatcher("/profile.jsp").forward(req, resp);
            return;
        }

        if (newPassword.length() < 6) {
            req.setAttribute("error", "New password must be at least 6 characters long.");
            req.setAttribute("user", userFromDb);
            req.getRequestDispatcher("/profile.jsp").forward(req, resp);
            return;
        }

        String hashed = PasswordUtil.hashPassword(newPassword);
        boolean changed = userDAO.updatePassword(sessionUser.getId(), hashed);

        if (changed) {
            req.getSession().setAttribute("successMessage", "Password updated successfully!");
        } else {
            req.getSession().setAttribute("errorMessage", "Failed to change password.");
        }
        resp.sendRedirect(req.getContextPath() + "/profile");
    }
}
