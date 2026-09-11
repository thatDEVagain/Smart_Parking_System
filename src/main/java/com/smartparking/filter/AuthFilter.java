package com.smartparking.filter;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.Arrays;
import java.util.List;

@WebFilter("/*")
public class AuthFilter implements Filter {

    private static final List<String> ADMIN_PAGES = Arrays.asList(
            "/admin-dashboard.jsp", "/manage-slots.jsp", "/add-slot.jsp",
            "/edit-slot.jsp", "/reservations.jsp", "/users.jsp", "/reports.jsp"
    );

    private static final List<String> USER_PROTECTED_PAGES = Arrays.asList(
            "/user-dashboard.jsp", "/reserve-slot.jsp", "/reservation-status.jsp",
            "/reservation-confirmation.jsp", "/booking-history.jsp", "/profile.jsp"
    );

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse resp = (HttpServletResponse) response;
        HttpSession session = req.getSession(false);

        String path = req.getServletPath();

        // Check if admin page is accessed
        boolean isAdminPage = ADMIN_PAGES.contains(path) || path.startsWith("/admin/") ||
                (path.startsWith("/admin") && !path.equals("/admin-login.jsp") && !path.equals("/admin-login"));

        if (isAdminPage) {
            boolean isLoggedInAdmin = (session != null && session.getAttribute("adminUser") != null);
            if (!isLoggedInAdmin) {
                resp.sendRedirect(req.getContextPath() + "/admin-login.jsp?error=unauthorized");
                return;
            }
        }

        // Check if user protected page is accessed
        boolean isUserPage = USER_PROTECTED_PAGES.contains(path) ||
                path.equals("/reserve") || path.equals("/cancel-reservation") || path.equals("/profile");

        if (isUserPage) {
            boolean isLoggedInUser = (session != null && session.getAttribute("user") != null);
            if (!isLoggedInUser) {
                resp.sendRedirect(req.getContextPath() + "/login.jsp?error=unauthorized");
                return;
            }
        }

        chain.doFilter(request, response);
    }
}
