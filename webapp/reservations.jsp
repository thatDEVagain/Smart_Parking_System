<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List, com.smartparking.model.Reservation, com.smartparking.util.DateTimeUtil" %>
<%
    List<Reservation> reservations = (List<Reservation>) request.getAttribute("reservations");
    if (reservations == null) {
        reservations = new com.smartparking.dao.ReservationDAO().getAllReservations(null, null, null);
    }
    String selectedStatus = (String) request.getAttribute("selectedStatus");
    String selectedDate = (String) request.getAttribute("selectedDate");
    String searchKeyword = (String) request.getAttribute("searchKeyword");
%>
<jsp:include page="includes/header.jsp">
    <jsp:param name="title" value="Manage Reservations - Admin Console"/>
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
        <a href="${pageContext.request.contextPath}/admin/reservations" class="sidebar-link active">
            <i class="bi bi-journal-text"></i> All Reservations
        </a>
        <a href="${pageContext.request.contextPath}/admin/users" class="sidebar-link">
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
                    Booking Master Log
                </span>
                <h1 class="fs-2 fw-bold text-white mb-1">Facility Reservation Directory</h1>
                <p class="text-secondary small mb-0">Inspect driver bookings, process physical barrier arrivals, or release parking stalls.</p>
            </div>
        </div>

        <jsp:include page="includes/alerts.jsp"/>

        <!-- Search & Filter Bar -->
        <div class="glass-card mb-4">
            <form action="${pageContext.request.contextPath}/admin/reservations" method="get" class="row g-3 align-items-end">
                <div class="col-md-4">
                    <label class="form-label" for="search">Keyword Search</label>
                    <div class="input-group">
                        <span class="input-group-text bg-dark border-secondary text-secondary"><i class="bi bi-search"></i></span>
                        <input type="text" class="form-control" id="search" name="search" 
                               value="<%= searchKeyword != null ? searchKeyword : "" %>" 
                               placeholder="Pass code, driver name, vehicle plate...">
                    </div>
                </div>

                <div class="col-md-3">
                    <label class="form-label" for="status">Filter by Status</label>
                    <select class="form-select" id="status" name="status">
                        <option value="ALL">All Statuses</option>
                        <option value="Pending" <%= "Pending".equalsIgnoreCase(selectedStatus) ? "selected" : "" %>>Pending</option>
                        <option value="Confirmed" <%= "Confirmed".equalsIgnoreCase(selectedStatus) ? "selected" : "" %>>Confirmed</option>
                        <option value="Active" <%= "Active".equalsIgnoreCase(selectedStatus) ? "selected" : "" %>>Active (Checked In)</option>
                        <option value="Completed" <%= "Completed".equalsIgnoreCase(selectedStatus) ? "selected" : "" %>>Completed</option>
                        <option value="Cancelled" <%= "Cancelled".equalsIgnoreCase(selectedStatus) ? "selected" : "" %>>Cancelled</option>
                        <option value="Rejected" <%= "Rejected".equalsIgnoreCase(selectedStatus) ? "selected" : "" %>>Rejected</option>
                    </select>
                </div>

                <div class="col-md-3">
                    <label class="form-label" for="date">Reservation Date</label>
                    <input type="date" class="form-control" id="date" name="date" 
                           value="<%= selectedDate != null ? selectedDate : "" %>">
                </div>

                <div class="col-md-2 d-flex gap-2">
                    <button type="submit" class="btn-smart-primary btn-sm flex-grow-1 justify-content-center">
                        <i class="bi bi-funnel-fill"></i> Filter
                    </button>
                    <a href="${pageContext.request.contextPath}/admin/reservations" class="btn-smart-outline btn-sm">
                        Reset
                    </a>
                </div>
            </form>
        </div>

        <!-- Reservations Table -->
        <div class="glass-card">
            <div class="table-responsive">
                <table class="table-smart mb-0">
                    <thead>
                        <tr>
                            <th>Pass Code</th>
                            <th>Driver</th>
                            <th>Stall</th>
                            <th>Plate / Class</th>
                            <th>Date</th>
                            <th>Window</th>
                            <th>Status</th>
                            <th>Manage Status</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% if (reservations != null && !reservations.isEmpty()) { 
                            for (Reservation r : reservations) {
                        %>
                            <tr>
                                <td>
                                    <span class="font-monospace fw-bold text-info"><%= r.getReservationCode() %></span>
                                </td>
                                <td>
                                    <div class="fw-bold text-white"><%= r.getUserName() != null ? r.getUserName() : "User #" + r.getUserId() %></div>
                                    <div class="text-secondary small"><%= r.getUserEmail() != null ? r.getUserEmail() : "" %></div>
                                </td>
                                <td>
                                    <span class="font-monospace fw-bold text-white fs-5"><%= r.getSlotNumber() %></span>
                                    <div class="text-muted small"><%= r.getFloor() %></div>
                                </td>
                                <td>
                                    <span class="font-monospace"><%= r.getVehicleNumber() %></span>
                                    <div class="text-secondary small"><%= r.getVehicleType() %></div>
                                </td>
                                <td><%= DateTimeUtil.formatDate(r.getReservationDate()) %></td>
                                <td>
                                    <%= DateTimeUtil.formatTime(r.getStartTime()) %> - <%= DateTimeUtil.formatTime(r.getEndTime()) %>
                                </td>
                                <td>
                                    <% if ("Confirmed".equalsIgnoreCase(r.getStatus())) { %>
                                        <span class="badge-status badge-available"><span class="status-dot"></span> Confirmed</span>
                                    <% } else if ("Active".equalsIgnoreCase(r.getStatus())) { %>
                                        <span class="badge-status badge-occupied"><span class="status-dot"></span> Active</span>
                                    <% } else if ("Completed".equalsIgnoreCase(r.getStatus())) { %>
                                        <span class="badge bg-secondary-subtle text-secondary border border-secondary px-2 py-1">Completed</span>
                                    <% } else if ("Cancelled".equalsIgnoreCase(r.getStatus())) { %>
                                        <span class="badge-status badge-maintenance"><span class="status-dot"></span> Cancelled</span>
                                    <% } else { %>
                                        <span class="badge-status badge-reserved"><span class="status-dot"></span> <%= r.getStatus() %></span>
                                    <% } %>
                                </td>
                                <td>
                                    <form action="${pageContext.request.contextPath}/admin/reservation-status" method="post" class="d-flex align-items-center gap-2">
                                        <input type="hidden" name="id" value="<%= r.getId() %>">
                                        <select name="status" class="form-select form-select-sm py-1 px-2" style="width: 130px;">
                                            <option value="Confirmed" <%= "Confirmed".equalsIgnoreCase(r.getStatus()) ? "selected" : "" %>>Confirmed</option>
                                            <option value="Active" <%= "Active".equalsIgnoreCase(r.getStatus()) ? "selected" : "" %>>Active</option>
                                            <option value="Completed" <%= "Completed".equalsIgnoreCase(r.getStatus()) ? "selected" : "" %>>Completed</option>
                                            <option value="Cancelled" <%= "Cancelled".equalsIgnoreCase(r.getStatus()) ? "selected" : "" %>>Cancelled</option>
                                            <option value="Rejected" <%= "Rejected".equalsIgnoreCase(r.getStatus()) ? "selected" : "" %>>Rejected</option>
                                        </select>
                                        <button type="submit" class="btn btn-sm btn-outline-warning rounded-pill" title="Update Status">
                                            <i class="bi bi-arrow-repeat"></i>
                                        </button>
                                    </form>
                                </td>
                            </tr>
                        <% 
                            }
                        } else { 
                        %>
                            <tr>
                                <td colspan="8" class="text-center py-4 text-secondary">
                                    No reservations matching filter criteria found.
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
