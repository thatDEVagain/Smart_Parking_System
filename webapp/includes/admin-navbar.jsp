<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    com.smartparking.model.Admin adminUser = (com.smartparking.model.Admin) session.getAttribute("adminUser");
    if (adminUser == null) {
        response.sendRedirect(request.getContextPath() + "/admin-login.jsp?error=unauthorized");
        return;
    }
    String activePage = (String) request.getAttribute("activeAdminPage");
%>

<header class="smart-navbar px-3">
    <div class="d-flex align-items-center justify-content-between w-100">
        <div class="d-flex align-items-center gap-3">
            <a class="navbar-brand-logo" href="${pageContext.request.contextPath}/admin/dashboard">
                <div class="brand-icon-box" style="background: linear-gradient(135deg, #EF4444, #F59E0B);">
                    <i class="bi bi-shield-shaded text-white"></i>
                </div>
                <span>ParkSmart <span style="color: #F59E0B;">Admin</span></span>
            </a>
            <span class="badge bg-danger-subtle text-danger border border-danger-subtle ms-2 px-2 py-1">Enterprise Ops</span>
        </div>

        <div class="d-flex align-items-center gap-3">
            <a href="${pageContext.request.contextPath}/index.jsp" target="_blank" class="btn btn-sm btn-outline-secondary rounded-pill text-white">
                <i class="bi bi-box-arrow-up-right me-1"></i> Public Site
            </a>
            <div class="dropdown">
                <button class="btn-smart-outline btn-sm dropdown-toggle" type="button" data-bs-toggle="dropdown">
                    <i class="bi bi-person-gear me-1 text-warning"></i> <%= adminUser.getUsername() %>
                </button>
                <ul class="dropdown-menu dropdown-menu-dark dropdown-menu-end" style="background: #0B132B; border: 1px solid var(--border-subtle);">
                    <li><a class="dropdown-item py-2" href="${pageContext.request.contextPath}/admin/dashboard"><i class="bi bi-speedometer2 me-2"></i>Dashboard</a></li>
                    <li><a class="dropdown-item py-2" href="${pageContext.request.contextPath}/admin/reports"><i class="bi bi-bar-chart-fill me-2"></i>Analytics</a></li>
                    <li><hr class="dropdown-divider border-secondary"></li>
                    <li><a class="dropdown-item py-2 text-danger" href="${pageContext.request.contextPath}/logout"><i class="bi bi-box-arrow-right me-2"></i>Logout</a></li>
                </ul>
            </div>
        </div>
    </div>
</header>
