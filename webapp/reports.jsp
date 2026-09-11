<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.Map, com.smartparking.model.DashboardStats" %>
<%
    DashboardStats stats = (DashboardStats) request.getAttribute("stats");
    if (stats == null) {
        stats = new com.smartparking.dao.ReservationDAO().getDashboardStats();
    }
    Map<String, Integer> weeklyTrends = (Map<String, Integer>) request.getAttribute("weeklyTrends");
    if (weeklyTrends == null) {
        weeklyTrends = new com.smartparking.dao.ReservationDAO().getWeeklyTrends();
    }
    Map<String, Integer> vehicleTypes = (Map<String, Integer>) request.getAttribute("vehicleTypes");
    if (vehicleTypes == null) {
        vehicleTypes = new com.smartparking.dao.ReservationDAO().getVehicleTypeDistribution();
    }

    // Build JSON arrays for charts
    StringBuilder trendLabels = new StringBuilder("[");
    StringBuilder trendData = new StringBuilder("[");
    boolean first = true;
    for (Map.Entry<String, Integer> entry : weeklyTrends.entrySet()) {
        if (!first) { trendLabels.append(","); trendData.append(","); }
        trendLabels.append("\"").append(entry.getKey()).append("\"");
        trendData.append(entry.getValue());
        first = false;
    }
    trendLabels.append("]");
    trendData.append("]");

    StringBuilder vehicleLabels = new StringBuilder("[");
    StringBuilder vehicleData = new StringBuilder("[");
    first = true;
    for (Map.Entry<String, Integer> entry : vehicleTypes.entrySet()) {
        if (!first) { vehicleLabels.append(","); vehicleData.append(","); }
        vehicleLabels.append("\"").append(entry.getKey()).append("\"");
        vehicleData.append(entry.getValue());
        first = false;
    }
    vehicleLabels.append("]");
    vehicleData.append("]");
%>
<jsp:include page="includes/header.jsp">
    <jsp:param name="title" value="Analytics & Reports - Admin Console"/>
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
        <a href="${pageContext.request.contextPath}/admin/users" class="sidebar-link">
            <i class="bi bi-people-fill"></i> Registered Drivers
        </a>

        <div class="sidebar-heading">Intelligence</div>
        <a href="${pageContext.request.contextPath}/admin/reports" class="sidebar-link active">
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
                    Intelligence & BI
                </span>
                <h1 class="fs-2 fw-bold text-white mb-1">Facility Analytics & Reports</h1>
                <p class="text-secondary small mb-0">Aggregate parking utilization, weekly booking cadence, and vehicle class segmentation.</p>
            </div>
            <button type="button" onclick="window.print()" class="btn-smart-outline btn-sm">
                <i class="bi bi-printer me-1"></i> Print / Export Report
            </button>
        </div>

        <jsp:include page="includes/alerts.jsp"/>

        <!-- High-Level KPI Summary -->
        <div class="row g-3 mb-4">
            <div class="col-xl-2 col-md-4 col-6">
                <div class="glass-card text-center py-3">
                    <div class="small text-secondary text-uppercase fw-bold">Total Bookings</div>
                    <div class="fs-3 fw-bold text-white mt-1"><%= stats.getTotalReservations() %></div>
                </div>
            </div>
            <div class="col-xl-2 col-md-4 col-6">
                <div class="glass-card text-center py-3">
                    <div class="small text-secondary text-uppercase fw-bold">Available Bays</div>
                    <div class="fs-3 fw-bold text-success mt-1"><%= stats.getAvailableSlots() %></div>
                </div>
            </div>
            <div class="col-xl-2 col-md-4 col-6">
                <div class="glass-card text-center py-3">
                    <div class="small text-secondary text-uppercase fw-bold">Occupied Bays</div>
                    <div class="fs-3 fw-bold text-primary mt-1"><%= stats.getOccupiedSlots() %></div>
                </div>
            </div>
            <div class="col-xl-2 col-md-4 col-6">
                <div class="glass-card text-center py-3">
                    <div class="small text-secondary text-uppercase fw-bold">Active Holds</div>
                    <div class="fs-3 fw-bold text-warning mt-1"><%= stats.getReservedSlots() %></div>
                </div>
            </div>
            <div class="col-xl-2 col-md-4 col-6">
                <div class="glass-card text-center py-3">
                    <div class="small text-secondary text-uppercase fw-bold">Completed Trips</div>
                    <div class="fs-3 fw-bold text-info mt-1"><%= stats.getCompletedReservations() %></div>
                </div>
            </div>
            <div class="col-xl-2 col-md-4 col-6">
                <div class="glass-card text-center py-3">
                    <div class="small text-secondary text-uppercase fw-bold">Cancelled</div>
                    <div class="fs-3 fw-bold text-danger mt-1"><%= stats.getCancelledReservations() %></div>
                </div>
            </div>
        </div>

        <!-- Charts Row -->
        <div class="row g-4 mb-4">
            <!-- Weekly Booking Trends Bar Chart -->
            <div class="col-lg-7">
                <div class="glass-card h-100">
                    <div class="d-flex justify-content-between align-items-center mb-3">
                        <h4 class="fs-5 text-white mb-0">Weekly Booking Cadence</h4>
                        <span class="small text-secondary">Past 7 Days</span>
                    </div>
                    <div style="height: 280px; position: relative;">
                        <canvas id="weeklyTrendsCanvas"></canvas>
                    </div>
                </div>
            </div>

            <!-- Vehicle Type Distribution Pie Chart -->
            <div class="col-lg-5">
                <div class="glass-card h-100">
                    <div class="d-flex justify-content-between align-items-center mb-3">
                        <h4 class="fs-5 text-white mb-0">Vehicle Fleet Distribution</h4>
                        <span class="small text-secondary">By Booking Count</span>
                    </div>
                    <div style="height: 280px; position: relative;">
                        <canvas id="vehicleDistributionCanvas"></canvas>
                    </div>
                </div>
            </div>
        </div>

        <!-- Summary Breakdown Table -->
        <div class="glass-card">
            <h4 class="fs-5 text-white mb-3">Facility Performance Breakdown</h4>
            <div class="table-responsive">
                <table class="table-smart mb-0">
                    <thead>
                        <tr>
                            <th>Metric Indicator</th>
                            <th>Current Count</th>
                            <th>Status Health</th>
                            <th>Operational Note</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td><strong>Total Monitored Bays</strong></td>
                            <td class="fs-5 fw-bold text-white"><%= stats.getTotalSlots() %></td>
                            <td><span class="badge bg-success-subtle text-success">Optimal</span></td>
                            <td class="small text-secondary">Full multi-floor coverage (Ground, 1st, 2nd, VIP).</td>
                        </tr>
                        <tr>
                            <td><strong>Active Bay Availability</strong></td>
                            <td class="fs-5 fw-bold text-success"><%= stats.getAvailableSlots() %></td>
                            <td><span class="badge bg-info-subtle text-info">Live</span></td>
                            <td class="small text-secondary">Stalls ready for instant online driver reservation.</td>
                        </tr>
                        <tr>
                            <td><strong>Physical Vehicles Parked</strong></td>
                            <td class="fs-5 fw-bold text-primary"><%= stats.getOccupiedSlots() %></td>
                            <td><span class="badge bg-primary-subtle text-primary">Active Flow</span></td>
                            <td class="small text-secondary">Confirmed through ultrasonic ground sensor mass detection.</td>
                        </tr>
                        <tr>
                            <td><strong>Sensor Calibrations / Offline</strong></td>
                            <td class="fs-5 fw-bold text-danger"><%= stats.getMaintenanceSlots() %></td>
                            <td>
                                <% if (stats.getMaintenanceSlots() > 0) { %>
                                    <span class="badge bg-danger-subtle text-danger">Action Required</span>
                                <% } else { %>
                                    <span class="badge bg-success-subtle text-success">All Clear</span>
                                <% } %>
                            </td>
                            <td class="small text-secondary">Stalls temporarily marked offline to prevent customer dispatch.</td>
                        </tr>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>

<script src="${pageContext.request.contextPath}/js/chart-config.js"></script>
<script>
    document.addEventListener('DOMContentLoaded', function () {
        initTrendsChart('weeklyTrendsCanvas', <%= trendLabels.toString() %>, <%= trendData.toString() %>);
        initVehicleDistributionChart('vehicleDistributionCanvas', <%= vehicleLabels.toString() %>, <%= vehicleData.toString() %>);
    });
</script>

<jsp:include page="includes/footer.jsp"/>
