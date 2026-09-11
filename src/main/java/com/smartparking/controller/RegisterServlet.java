package com.smartparking.controller;

import com.smartparking.dao.UserDAO;
import com.smartparking.model.User;
import com.smartparking.util.PasswordUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher("register.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String name = req.getParameter("name");
        String email = req.getParameter("email");
        String phone = req.getParameter("phone");
        String username = req.getParameter("username");
        String password = req.getParameter("password");
        String confirmPassword = req.getParameter("confirmPassword");
        String vehicleNumber = req.getParameter("vehicleNumber");
        String vehicleType = req.getParameter("vehicleType");

        // Basic presence validation
        if (isEmpty(name) || isEmpty(email) || isEmpty(phone) || isEmpty(username) ||
                isEmpty(password) || isEmpty(confirmPassword) || isEmpty(vehicleNumber) || isEmpty(vehicleType)) {
            req.setAttribute("error", "All fields are required. Please fill out the entire form.");
            preserveFormInputs(req, name, email, phone, username, vehicleNumber, vehicleType);
            req.getRequestDispatcher("register.jsp").forward(req, resp);
            return;
        }

        name = name.trim();
        email = email.trim().toLowerCase();
        phone = phone.trim();
        username = username.trim().toLowerCase();
        vehicleNumber = vehicleNumber.trim().toUpperCase();
        vehicleType = vehicleType.trim();

        // Password matching
        if (!password.equals(confirmPassword)) {
            req.setAttribute("error", "Passwords do not match. Please re-enter.");
            preserveFormInputs(req, name, email, phone, username, vehicleNumber, vehicleType);
            req.getRequestDispatcher("register.jsp").forward(req, resp);
            return;
        }

        if (password.length() < 6) {
            req.setAttribute("error", "Password must be at least 6 characters long.");
            preserveFormInputs(req, name, email, phone, username, vehicleNumber, vehicleType);
            req.getRequestDispatcher("register.jsp").forward(req, resp);
            return;
        }

        // Email format check
        if (!email.matches("^[A-Za-z0-9+_.-]+@(.+)$")) {
            req.setAttribute("error", "Please provide a valid email address.");
            preserveFormInputs(req, name, email, phone, username, vehicleNumber, vehicleType);
            req.getRequestDispatcher("register.jsp").forward(req, resp);
            return;
        }

        // Duplicate checks
        if (userDAO.isEmailTaken(email, 0)) {
            req.setAttribute("error", "An account with this email address already exists.");
            preserveFormInputs(req, name, email, phone, username, vehicleNumber, vehicleType);
            req.getRequestDispatcher("register.jsp").forward(req, resp);
            return;
        }

        if (userDAO.isUsernameTaken(username, 0)) {
            req.setAttribute("error", "This username is already taken. Please choose another.");
            preserveFormInputs(req, name, email, phone, username, vehicleNumber, vehicleType);
            req.getRequestDispatcher("register.jsp").forward(req, resp);
            return;
        }

        // Hash password and save
        String hashedPassword = PasswordUtil.hashPassword(password);
        User user = new User(name, email, phone, username, hashedPassword, vehicleNumber, vehicleType);

        boolean created = userDAO.register(user);
        if (created) {
            req.getSession().setAttribute("successMessage", "Account created successfully! You can now log in.");
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
        } else {
            req.setAttribute("error", "System error while creating account. Please try again later.");
            preserveFormInputs(req, name, email, phone, username, vehicleNumber, vehicleType);
            req.getRequestDispatcher("register.jsp").forward(req, resp);
        }
    }

    private boolean isEmpty(String s) {
        return s == null || s.trim().isEmpty();
    }

    private void preserveFormInputs(HttpServletRequest req, String name, String email, String phone,
                                    String username, String vehicleNumber, String vehicleType) {
        req.setAttribute("formName", name);
        req.setAttribute("formEmail", email);
        req.setAttribute("formPhone", phone);
        req.setAttribute("formUsername", username);
        req.setAttribute("formVehicleNumber", vehicleNumber);
        req.setAttribute("formVehicleType", vehicleType);
    }
}
