<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List, com.smartparking.model.ParkingSlot" %>
<%
    List<ParkingSlot> slots = (List<ParkingSlot>) request.getAttribute("slots");
    if (slots == null) {
        slots = new com.smartparking.dao.ParkingSlotDAO().getAllSlots();
    }
    List<String> floors = (List<String>) request.getAttribute("floors");
    if (floors == null) {
        floors = new com.smartparking.dao.ParkingSlotDAO().getAllFloors();
    }
    List<String> areas = (List<String>) request.getAttribute("areas");
    if (areas == null) {
        areas = new com.smartparking.dao.ParkingSlotDAO().getAllAreas();
    }
%>
<jsp:include page="includes/header.jsp">
    <jsp:param name="title" value="Manage Parking Slots - Admin Console"/>
</jsp:include>
<jsp:include page="includes/admin-navbar.jsp"/>

<div class="dashboard-layout">
    <!-- Sidebar -->
    <aside class="dashboard-sidebar">
        <div class="sidebar-heading">Operations</div>
        <a href="${pageContext.request.contextPath}/admin/dashboard" class="sidebar-link">
            <i class="bi bi-speedometer2"></i> Dashboard Overview
        </a>
        <a href="${pageContext.request.contextPath}/admin/slots" class="sidebar-link active">
            <i class="bi bi-grid-3x3-gap-fill"></i> Manage Parking Slots
        </a>
        <a href="${pageContext.request.contextPath}/add-slot.jsp" class="sidebar-link">
            <i class="bi bi-plus-square-fill"></i> Add New Slot
        </a>

        <div class="sidebar-heading">Bookings & Users</div>
        <a href="${pageContext.request.contextPath}/admin/reservations" class="sidebar-link">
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
                    Bay Infrastructure
                </span>
                <h1 class="fs-2 fw-bold text-white mb-1">Manage Facility Parking Bays</h1>
                <p class="text-secondary small mb-0">Configure stalls, override sensor telemetry, manage maintenance states, or add new bays.</p>
            </div>
            <a href="${pageContext.request.contextPath}/add-slot.jsp" class="btn-smart-primary btn-sm">
                <i class="bi bi-plus-lg"></i> Register New Slot
            </a>
        </div>

        <jsp:include page="includes/alerts.jsp"/>

        <!-- Filters Bar -->
        <div class="glass-card mb-4">
            <form action="${pageContext.request.contextPath}/admin/slots" method="get" class="row g-3 align-items-end">
                <div class="col-md-3">
                    <label class="form-label" for="floor">Floor</label>
                    <select class="form-select" id="floor" name="floor">
                        <option value="ALL">All Floors</option>
                        <% for (String f : floors) { %>
                            <option value="<%= f %>" <%= f.equalsIgnoreCase(request.getParameter("floor")) ? "selected" : "" %>><%= f %></option>
                        <% } %>
                    </select>
                </div>

                <div class="col-md-3">
                    <label class="form-label" for="vehicleType">Vehicle Type</label>
                    <select class="form-select" id="vehicleType" name="vehicleType">
                        <option value="ALL">All Vehicle Classes</option>
                        <option value="Car" <%= "Car".equalsIgnoreCase(request.getParameter("vehicleType")) ? "selected" : "" %>>Car</option>
                        <option value="EV" <%= "EV".equalsIgnoreCase(request.getParameter("vehicleType")) ? "selected" : "" %>>EV (Electric)</option>
                        <option value="Bike" <%= "Bike".equalsIgnoreCase(request.getParameter("vehicleType")) ? "selected" : "" %>>Bike</option>
                    </select>
                </div>

                <div class="col-md-3">
                    <label class="form-label" for="status">Bay Status</label>
                    <select class="form-select" id="status" name="status">
                        <option value="ALL">All Statuses</option>
                        <option value="Available" <%= "Available".equalsIgnoreCase(request.getParameter("status")) ? "selected" : "" %>>Available</option>
                        <option value="Occupied" <%= "Occupied".equalsIgnoreCase(request.getParameter("status")) ? "selected" : "" %>>Occupied</option>
                        <option value="Reserved" <%= "Reserved".equalsIgnoreCase(request.getParameter("status")) ? "selected" : "" %>>Reserved</option>
                        <option value="Maintenance" <%= "Maintenance".equalsIgnoreCase(request.getParameter("status")) ? "selected" : "" %>>Maintenance</option>
                    </select>
                </div>

                <div class="col-md-3 d-flex gap-2">
                    <button type="submit" class="btn-smart-primary btn-sm flex-grow-1 justify-content-center">
                        <i class="bi bi-filter"></i> Apply Filter
                    </button>
                    <a href="${pageContext.request.contextPath}/admin/slots" class="btn-smart-outline btn-sm">
                        Reset
                    </a>
                </div>
            </form>
        </div>

        <!-- Slots Table -->
        <div class="glass-card">
            <div class="table-responsive">
                <table class="table-smart mb-0">
                    <thead>
                        <tr>
                            <th>Stall ID</th>
                            <th>Location</th>
                            <th>Floor</th>
                            <th>Vehicle Type</th>
                            <th>Stall Type</th>
                            <th>Live Status</th>
                            <th>Override Status</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for (ParkingSlot s : slots) { %>
                            <tr>
                                <td><span class="fs-5 fw-bold text-white font-monospace"><%= s.getSlotNumber() %></span></td>
                                <td><%= s.getParkingArea() %></td>
                                <td><%= s.getFloor() %></td>
                                <td><%= s.getVehicleType() %></td>
                                <td><span class="badge bg-dark border border-secondary text-info"><%= s.getSlotType() %></span></td>
                                <td>
                                    <% if ("Available".equalsIgnoreCase(s.getStatus())) { %>
                                        <span class="badge-status badge-available"><span class="status-dot"></span> Available</span>
                                    <% } else if ("Reserved".equalsIgnoreCase(s.getStatus())) { %>
                                        <span class="badge-status badge-reserved"><span class="status-dot"></span> Reserved</span>
                                    <% } else if ("Occupied".equalsIgnoreCase(s.getStatus())) { %>
                                        <span class="badge-status badge-occupied"><span class="status-dot"></span> Occupied</span>
                                    <% } else { %>
                                        <span class="badge-status badge-maintenance"><span class="status-dot"></span> Maintenance</span>
                                    <% } %>
                                </td>
                                <td>
                                    <!-- Direct status changer form -->
                                    <form action="${pageContext.request.contextPath}/admin/slots" method="post" class="d-inline">
                                        <input type="hidden" name="action" value="updateStatus">
                                        <input type="hidden" name="id" value="<%= s.getId() %>">
                                        <select name="status" class="form-select form-select-sm d-inline-block w-auto py-1 px-2" onchange="this.form.submit()">
                                            <option value="Available" <%= "Available".equalsIgnoreCase(s.getStatus()) ? "selected" : "" %>>Available</option>
                                            <option value="Occupied" <%= "Occupied".equalsIgnoreCase(s.getStatus()) ? "selected" : "" %>>Occupied</option>
                                            <option value="Reserved" <%= "Reserved".equalsIgnoreCase(s.getStatus()) ? "selected" : "" %>>Reserved</option>
                                            <option value="Maintenance" <%= "Maintenance".equalsIgnoreCase(s.getStatus()) ? "selected" : "" %>>Maintenance</option>
                                        </select>
                                    </form>
                                </td>
                                <td>
                                    <div class="d-flex gap-2">
                                        <a href="${pageContext.request.contextPath}/admin/slots?action=edit&id=<%= s.getId() %>" 
                                           class="btn btn-sm btn-outline-warning rounded-pill" title="Edit Slot Details">
                                            <i class="bi bi-pencil-square"></i>
                                        </a>
                                        <a href="${pageContext.request.contextPath}/admin/slots?action=delete&id=<%= s.getId() %>" 
                                           class="btn btn-sm btn-outline-danger rounded-pill" 
                                           onclick="return confirm('Delete slot <%= s.getSlotNumber() %>? This can only succeed if there are no active bookings.');"
                                           title="Delete Slot">
                                            <i class="bi bi-trash"></i>
                                        </a>
                                    </div>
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
