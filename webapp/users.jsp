<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List, com.smartparking.model.User, com.smartparking.util.DateTimeUtil" %>
<%
    List<User> userList = (List<User>) request.getAttribute("users");
    if (userList == null) {
        userList = new com.smartparking.dao.UserDAO().getAllUsers();
    }
%>
<jsp:include page="includes/header.jsp">
    <jsp:param name="title" value="Registered Drivers - Admin Console"/>
</jsp:include>
<jsp:include page="includes/admin-navbar.jsp"/>

<div class="dashboard-layout">
    <!-- Sidebar -->
    <aside class="dashboard-sidebar">
        <div class="sidebar-heading">Operations</div>
        <a href="${pageContext.request.contextPath}/admin/dashboard" class="sidebar-link">
            <i class="bi bi-speedometer2"></i> Dashboard Overview
        </a>
        <a href="${pageContext.request.contextPath}/admin/slots" class="sidebar-link">
            <i class="bi bi-grid-3x3-gap-fill"></i> Manage Parking Slots
        </a>
        <a href="${pageContext.request.contextPath}/add-slot.jsp" class="sidebar-link">
            <i class="bi bi-plus-square-fill"></i> Add New Slot
        </a>

        <div class="sidebar-heading">Bookings & Users</div>
        <a href="${pageContext.request.contextPath}/admin/reservations" class="sidebar-link">
            <i class="bi bi-journal-text"></i> All Reservations
        </a>
        <a href="${pageContext.request.contextPath}/admin/users" class="sidebar-link active">
            <i class="bi bi-people-fill"></i> Registered Drivers
        </a>

        <div class="sidebar-heading">Intelligence</div>
        <a href="${pageContext.request.contextPath}/admin/reports" class="sidebar-link">
            <i class="bi bi-bar-chart-line-fill"></i> Analytics & Reports
        </a>

        <div class="mt-auto pt-4 border-top" style="border-color: var(--border-subtle) !important;">
            <a href="${pageContext.request.contextPath}/logout" class="sidebar-link text-danger">
                <i class="bi bi-box-arrow-right text-danger"></i> Sign Out
            </a>
        </div>
    </aside>

    <!-- Main Content -->
    <div class="dashboard-content">
        <div class="d-flex flex-column flex-md-row justify-content-between align-items-md-center gap-3 mb-4">
            <div>
                <span class="hero-tag mb-2" style="background: rgba(245, 158, 11, 0.1); border-color: rgba(245, 158, 11, 0.3); color: #F59E0B;">
                    User Directory
                </span>
                <h1 class="fs-2 fw-bold text-white mb-1">Registered Facility Drivers</h1>
                <p class="text-secondary small mb-0">Total <strong class="text-white"><%= userList.size() %></strong> drivers enrolled in the smart parking system.</p>
            </div>
        </div>

        <jsp:include page="includes/alerts.jsp"/>

        <div class="glass-card">
            <div class="table-responsive">
                <table class="table-smart mb-0">
                    <thead>
                        <tr>
                            <th>Driver ID</th>
                            <th>Full Name</th>
                            <th>Username</th>
                            <th>Contact Information</th>
                            <th>Registered Vehicle</th>
                            <th>Enrolled Date</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for (User u : userList) { %>
                            <tr>
                                <td><span class="font-monospace text-muted">#<%= u.getId() %></span></td>
                                <td>
                                    <div class="fw-bold text-white"><%= u.getName() %></div>
                                    <span class="badge bg-dark border border-secondary text-info small">Driver</span>
                                </td>
                                <td><code class="text-white">@<%= u.getUsername() %></code></td>
                                <td>
                                    <div><i class="bi bi-envelope me-1 text-secondary"></i> <%= u.getEmail() %></div>
                                    <div class="small text-secondary"><i class="bi bi-phone me-1"></i> <%= u.getPhone() %></div>
                                </td>
                                <td>
                                    <span class="font-monospace fw-bold text-info"><%= u.getVehicleNumber() %></span>
                                    <div class="small text-secondary"><%= u.getVehicleType() %></div>
                                </td>
                                <td>
                                    <span class="small text-secondary"><%= u.getCreatedAt() != null ? u.getCreatedAt().toString().substring(0, 10) : "-" %></span>
                                </td>
                            </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>

<jsp:include page="includes/footer.jsp"/>
