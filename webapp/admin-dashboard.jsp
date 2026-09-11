<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List, com.smartparking.model.DashboardStats, com.smartparking.model.Reservation, com.smartparking.util.DateTimeUtil" %>
<%
    DashboardStats stats = (DashboardStats) request.getAttribute("stats");
    if (stats == null) {
        stats = new com.smartparking.dao.ReservationDAO().getDashboardStats();
    }
    List<Reservation> recentReservations = (List<Reservation>) request.getAttribute("recentReservations");
    if (recentReservations == null) {
        recentReservations = new com.smartparking.dao.ReservationDAO().getAllReservations(null, null, null);
        if (recentReservations.size() > 8) {
            recentReservations = recentReservations.subList(0, 8);
        }
    }
%>
<jsp:include page="includes/header.jsp">
    <jsp:param name="title" value="Admin Command Console - Smart Parking"/>
</jsp:include>
<jsp:include page="includes/admin-navbar.jsp"/>

<div class="dashboard-layout">
    <!-- Sidebar -->
    <aside class="dashboard-sidebar">
        <div class="sidebar-heading">Operations</div>
        <a href="${pageContext.request.contextPath}/admin/dashboard" class="sidebar-link active">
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
                    <span class="status-dot" style="background: #F59E0B;"></span> Facility Telemetry Active
                </span>
                <h1 class="fs-2 fw-bold text-white mb-1">Facility Operations Command</h1>
                <p class="text-secondary small mb-0">Live ultrasonic bay tracking, active holds, driver records, and status overrides.</p>
            </div>
            <div class="d-flex gap-2">
                <a href="${pageContext.request.contextPath}/add-slot.jsp" class="btn-smart-primary btn-sm">
                    <i class="bi bi-plus-lg"></i> Add Parking Bay
                </a>
                <a href="${pageContext.request.contextPath}/admin/reports" class="btn-smart-outline btn-sm">
                    <i class="bi bi-file-earmark-bar-graph"></i> View Reports
                </a>
            </div>
        </div>

        <jsp:include page="includes/alerts.jsp"/>

        <!-- Top Metric KPI Cards -->
        <div class="row g-3 mb-4">
            <div class="col-xl-3 col-sm-6">
                <div class="kpi-card">
                    <div>
                        <div class="kpi-value text-white"><%= stats.getTotalSlots() %></div>
                        <div class="kpi-label">Total Monitored Bays</div>
                    </div>
                    <div class="kpi-icon-box kpi-icon-total">
                        <i class="bi bi-p-square"></i>
                    </div>
                </div>
            </div>

            <div class="col-xl-3 col-sm-6">
                <div class="kpi-card">
                    <div>
                        <div class="kpi-value text-success"><%= stats.getAvailableSlots() %></div>
                        <div class="kpi-label">Available Now</div>
                    </div>
                    <div class="kpi-icon-box kpi-icon-available">
                        <i class="bi bi-check-circle"></i>
                    </div>
                </div>
            </div>

            <div class="col-xl-3 col-sm-6">
                <div class="kpi-card">
                    <div>
                        <div class="kpi-value text-primary"><%= stats.getOccupiedSlots() %></div>
                        <div class="kpi-label">Vehicles Occupying</div>
                    </div>
                    <div class="kpi-icon-box kpi-icon-occupied">
                        <i class="bi bi-car-front-fill"></i>
                    </div>
                </div>
            </div>

            <div class="col-xl-3 col-sm-6">
                <div class="kpi-card">
                    <div>
                        <div class="kpi-value text-warning"><%= stats.getReservedSlots() %></div>
                        <div class="kpi-label">Active Bay Holds</div>
                    </div>
                    <div class="kpi-icon-box kpi-icon-reserved">
                        <i class="bi bi-clock-history"></i>
                    </div>
                </div>
            </div>
        </div>

        <!-- Secondary Stats Row -->
        <div class="row g-3 mb-4">
            <div class="col-xl-3 col-sm-6">
                <div class="glass-card py-3">
                    <div class="small text-secondary text-uppercase fw-bold">Registered Drivers</div>
                    <div class="fs-3 fw-bold text-white mt-1"><%= stats.getTotalUsers() %></div>
                </div>
            </div>
            <div class="col-xl-3 col-sm-6">
                <div class="glass-card py-3">
                    <div class="small text-secondary text-uppercase fw-bold">Total Reservations</div>
                    <div class="fs-3 fw-bold text-info mt-1"><%= stats.getTotalReservations() %></div>
                </div>
            </div>
            <div class="col-xl-3 col-sm-6">
                <div class="glass-card py-3">
                    <div class="small text-secondary text-uppercase fw-bold">Completed Trips</div>
                    <div class="fs-3 fw-bold text-success mt-1"><%= stats.getCompletedReservations() %></div>
                </div>
            </div>
            <div class="col-xl-3 col-sm-6">
                <div class="glass-card py-3">
                    <div class="small text-secondary text-uppercase fw-bold">Cancelled / Released</div>
                    <div class="fs-3 fw-bold text-danger mt-1"><%= stats.getCancelledReservations() %></div>
                </div>
            </div>
        </div>

        <!-- Charts & Control Panel -->
        <div class="row g-4 mb-4">
            <!-- Donut Chart -->
            <div class="col-lg-5">
                <div class="glass-card h-100">
                    <div class="d-flex justify-content-between align-items-center mb-3">
                        <h4 class="fs-5 text-white mb-0">Real-Time Bay Utilization</h4>
                        <span class="badge bg-dark border border-secondary text-info small">Sensors Online</span>
                    </div>
                    <div style="height: 240px; position: relative;">
                        <canvas id="occupancyDoughnut"></canvas>
                    </div>
                    <div class="row g-2 text-center pt-3 mt-2 border-top" style="border-color: var(--border-subtle) !important;">
                        <div class="col-3">
                            <span class="small text-success fw-bold"><%= stats.getAvailableSlots() %></span>
                            <div class="text-muted" style="font-size: 0.72rem;">Available</div>
                        </div>
                        <div class="col-3">
                            <span class="small text-primary fw-bold"><%= stats.getOccupiedSlots() %></span>
                            <div class="text-muted" style="font-size: 0.72rem;">Occupied</div>
                        </div>
                        <div class="col-3">
                            <span class="small text-warning fw-bold"><%= stats.getReservedSlots() %></span>
                            <div class="text-muted" style="font-size: 0.72rem;">Reserved</div>
                        </div>
                        <div class="col-3">
                            <span class="small text-danger fw-bold"><%= stats.getMaintenanceSlots() %></span>
                            <div class="text-muted" style="font-size: 0.72rem;">Maintenance</div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Quick Action & Hub Status -->
            <div class="col-lg-7">
                <div class="glass-card h-100 d-flex flex-column justify-content-between">
                    <div>
                        <h4 class="fs-5 text-white mb-3">Facility Quick Dispatch</h4>
                        <div class="row g-3 mb-4">
                            <div class="col-sm-6">
                                <a href="${pageContext.request.contextPath}/admin/slots" class="p-3 rounded d-block text-white" style="background: rgba(255, 255, 255, 0.03); border: 1px solid var(--border-subtle);">
                                    <div class="d-flex align-items-center gap-3">
                                        <i class="bi bi-toggles2 fs-3 text-warning"></i>
                                        <div>
                                            <div class="fw-bold">Bay Status Overrides</div>
                                            <div class="small text-secondary">Switch stalls to Maintenance or Available</div>
                                        </div>
                                    </div>
                                </a>
                            </div>

                            <div class="col-sm-6">
                                <a href="${pageContext.request.contextPath}/admin/reservations" class="p-3 rounded d-block text-white" style="background: rgba(255, 255, 255, 0.03); border: 1px solid var(--border-subtle);">
                                    <div class="d-flex align-items-center gap-3">
                                        <i class="bi bi-check2-all fs-3 text-success"></i>
                                        <div>
                                            <div class="fw-bold">Approve / Complete</div>
                                            <div class="small text-secondary">Process customer check-ins and departures</div>
                                        </div>
                                    </div>
                                </a>
                            </div>
                        </div>
                    </div>

                    <div class="p-3 rounded" style="background: rgba(0, 180, 216, 0.08); border: 1px solid rgba(0, 180, 216, 0.25);">
                        <div class="d-flex align-items-center gap-2 text-white fw-bold mb-1">
                            <i class="bi bi-shield-check" style="color: var(--cyan-accent);"></i> ACID Database Lock Concurrency Protection
                        </div>
                        <div class="small text-secondary">
                            Row-level locking protects all 22 parking bays during simultaneous booking spikes, ensuring 0% double-booking overlap.
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Recent Reservations Table -->
        <div class="glass-card">
            <div class="d-flex justify-content-between align-items-center mb-3">
                <h4 class="fs-5 text-white mb-0">Recent Facility Reservations</h4>
                <a href="${pageContext.request.contextPath}/admin/reservations" class="small" style="color: var(--cyan-accent);">View All Reservations &rarr;</a>
            </div>

            <div class="table-responsive">
                <table class="table-smart mb-0">
                    <thead>
                        <tr>
                            <th>Pass Code</th>
                            <th>Driver</th>
                            <th>Stall</th>
                            <th>Plate</th>
                            <th>Date</th>
                            <th>Time Window</th>
                            <th>Status</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for (Reservation r : recentReservations) { %>
                            <tr>
                                <td><span class="font-monospace text-info"><%= r.getReservationCode() %></span></td>
                                <td><strong class="text-white"><%= r.getUserName() != null ? r.getUserName() : "User #" + r.getUserId() %></strong></td>
                                <td><span class="font-monospace fw-bold text-white fs-5"><%= r.getSlotNumber() %></span></td>
                                <td><%= r.getVehicleNumber() %></td>
                                <td><%= DateTimeUtil.formatDate(r.getReservationDate()) %></td>
                                <td><%= DateTimeUtil.formatTime(r.getStartTime()) %> - <%= DateTimeUtil.formatTime(r.getEndTime()) %></td>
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
                                    <form action="${pageContext.request.contextPath}/admin/reservation-status" method="post" class="d-inline">
                                        <input type="hidden" name="id" value="<%= r.getId() %>">
                                        <% if ("Confirmed".equalsIgnoreCase(r.getStatus())) { %>
                                            <input type="hidden" name="status" value="Active">
                                            <button type="submit" class="btn btn-sm btn-outline-primary rounded-pill px-2" title="Mark Vehicle Arrived (Active)">
                                                <i class="bi bi-car-front"></i> Check In
                                            </button>
                                        <% } else if ("Active".equalsIgnoreCase(r.getStatus())) { %>
                                            <input type="hidden" name="status" value="Completed">
                                            <button type="submit" class="btn btn-sm btn-outline-success rounded-pill px-2" title="Mark Completed (Release Bay)">
                                                <i class="bi bi-check-lg"></i> Complete
                                            </button>
                                        <% } else { %>
                                            <span class="text-muted small">-</span>
                                        <% } %>
                                    </form>
                                </td>
                            </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>

<script src="${pageContext.request.contextPath}/js/chart-config.js"></script>
<script>
    document.addEventListener('DOMContentLoaded', function () {
        initOccupancyChart('occupancyDoughnut', 
            <%= stats.getAvailableSlots() %>, 
            <%= stats.getOccupiedSlots() %>, 
            <%= stats.getReservedSlots() %>, 
            <%= stats.getMaintenanceSlots() %>
        );
    });
</script>

<jsp:include page="includes/footer.jsp"/>
