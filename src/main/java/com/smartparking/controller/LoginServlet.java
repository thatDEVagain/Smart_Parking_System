package com.smartparking.controller;

import com.smartparking.dao.AdminDAO;
import com.smartparking.dao.UserDAO;
import com.smartparking.model.Admin;
import com.smartparking.model.User;
import com.smartparking.util.PasswordUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet(urlPatterns = {"/login", "/admin-login"})
public class LoginServlet extends HttpServlet {

    private final UserDAO userDAO = new UserDAO();
    private final AdminDAO adminDAO = new AdminDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String path = req.getServletPath();
        if ("/admin-login".equals(path)) {
            req.getRequestDispatcher("admin-login.jsp").forward(req, resp);
        } else {
            req.getRequestDispatcher("login.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String path = req.getServletPath();
        String roleType = req.getParameter("roleType");
        boolean isAdmin = "/admin-login".equals(path) || "ADMIN".equalsIgnoreCase(roleType);

        String identifier = req.getParameter("identifier"); // email or username
        String password = req.getParameter("password");

        if (identifier == null || identifier.trim().isEmpty() || password == null || password.trim().isEmpty()) {
            String errorMsg = "Please enter both username/email and password.";
            if (isAdmin) {
                req.setAttribute("error", errorMsg);
                req.getRequestDispatcher("admin-login.jsp").forward(req, resp);
            } else {
                req.setAttribute("error", errorMsg);
                req.getRequestDispatcher("login.jsp").forward(req, resp);
            }
            return;
        }

        identifier = identifier.trim();

        if (isAdmin) {
            Admin admin = adminDAO.validate(identifier, password);
            if (admin != null) {
                HttpSession session = req.getSession(true);
                session.setAttribute("adminUser", admin);
                session.setAttribute("role", "ADMIN");
                session.setAttribute("successMessage", "Welcome back, Admin " + admin.getName() + "!");
                resp.sendRedirect(req.getContextPath() + "/admin/dashboard");
            } else {
                req.setAttribute("error", "Invalid admin credentials. Please try again.");
                req.getRequestDispatcher("admin-login.jsp").forward(req, resp);
            }
        } else {
            User user = userDAO.findByUsernameOrEmail(identifier);
            if (user != null && PasswordUtil.verifyPassword(password, user.getPassword())) {
                HttpSession session = req.getSession(true);
                session.setAttribute("user", user);
                session.setAttribute("role", "USER");
                session.setAttribute("successMessage", "Welcome back, " + user.getName() + "!");
                resp.sendRedirect(req.getContextPath() + "/user-dashboard.jsp");
            } else {
                req.setAttribute("error", "Invalid email/username or password.");
                req.getRequestDispatcher("login.jsp").forward(req, resp);
            }
        }
    }
}
