<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List, com.smartparking.model.User, com.smartparking.model.Reservation, com.smartparking.dao.ReservationDAO, com.smartparking.dao.ParkingSlotDAO, com.smartparking.util.DateTimeUtil" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp?error=unauthorized");
        return;
    }

    ReservationDAO resDAO = new ReservationDAO();
    ParkingSlotDAO slotDAO = new ParkingSlotDAO();

    List<Reservation> userReservations = resDAO.getUserReservations(user.getId());
    int availableSlotsCount = slotDAO.countByStatus("Available");

    int totalBookings = userReservations.size();
    int activeBookings = 0;
    int cancelledBookings = 0;
    Reservation currentActiveRes = null;

    for (Reservation r : userReservations) {
        if ("Confirmed".equalsIgnoreCase(r.getStatus()) || "Active".equalsIgnoreCase(r.getStatus())) {
            activeBookings++;
            if (currentActiveRes == null) {
                currentActiveRes = r;
            }
        } else if ("Cancelled".equalsIgnoreCase(r.getStatus())) {
            cancelledBookings++;
        }
    }
%>
<jsp:include page="includes/header.jsp">
    <jsp:param name="title" value="Driver Dashboard - Smart Parking"/>
</jsp:include>
<jsp:include page="includes/navbar.jsp"/>

<main class="py-5">
    <div class="container">
        <!-- Welcome Hero -->
        <div class="d-flex flex-column flex-md-row justify-content-between align-items-md-center gap-3 mb-4">
            <div>
                <div class="badge-status badge-available mb-2">
                    <span class="status-dot"></span> Driver Console Active
                </div>
                <h1 class="fs-2 fw-bold text-white mb-1">Welcome back, <%= user.getName() %>!</h1>
                <p class="text-secondary small mb-0">Vehicle: <strong class="text-white"><%= user.getVehicleNumber() %></strong> (<%= user.getVehicleType() %>) &bull; <%= user.getEmail() %></p>
            </div>
            <div class="d-flex gap-2">
                <a href="${pageContext.request.contextPath}/reserve" class="btn-smart-primary btn-sm">
                    <i class="bi bi-plus-circle-fill"></i> Reserve Stall
                </a>
                <a href="${pageContext.request.contextPath}/slots" class="btn-smart-outline btn-sm">
                    <i class="bi bi-grid-3x3-gap"></i> Browse Bays
                </a>
            </div>
        </div>

        <jsp:include page="includes/alerts.jsp"/>

        <!-- KPI Cards Grid -->
        <div class="row g-3 mb-4">
            <div class="col-xl-3 col-sm-6">
                <div class="kpi-card">
                    <div>
                        <div class="kpi-value text-success"><%= availableSlotsCount %></div>
                        <div class="kpi-label">Available Bays Now</div>
                    </div>
                    <div class="kpi-icon-box kpi-icon-available">
                        <i class="bi bi-p-circle"></i>
                    </div>
                </div>
            </div>

            <div class="col-xl-3 col-sm-6">
                <div class="kpi-card">
                    <div>
                        <div class="kpi-value" style="color: var(--cyan-accent);"><%= activeBookings %></div>
                        <div class="kpi-label">Active / Upcoming Holds</div>
                    </div>
                    <div class="kpi-icon-box kpi-icon-total">
                        <i class="bi bi-calendar-check"></i>
                    </div>
                </div>
            </div>

            <div class="col-xl-3 col-sm-6">
                <div class="kpi-card">
                    <div>
                        <div class="kpi-value text-white"><%= totalBookings %></div>
                        <div class="kpi-label">Total Completed Trips</div>
                    </div>
                    <div class="kpi-icon-box kpi-icon-occupied">
                        <i class="bi bi-journal-check"></i>
                    </div>
                </div>
            </div>

            <div class="col-xl-3 col-sm-6">
                <div class="kpi-card">
                    <div>
                        <div class="kpi-value text-danger"><%= cancelledBookings %></div>
                        <div class="kpi-label">Cancelled Holds</div>
                    </div>
                    <div class="kpi-icon-box" style="background: rgba(239, 68, 68, 0.15); color: #EF4444;">
                        <i class="bi bi-x-octagon"></i>
                    </div>
                </div>
            </div>
        </div>

        <!-- Active Hold Banner (if any) -->
        <% if (currentActiveRes != null) { %>
            <div class="double-bezel-card mb-4" style="border-color: rgba(0, 245, 212, 0.4);">
                <div class="double-bezel-inner">
                    <div class="d-flex flex-column flex-md-row justify-content-between align-items-md-center gap-3">
                        <div class="d-flex align-items-center gap-3">
                            <div class="brand-icon-box" style="width: 54px; height: 54px; font-size: 1.8rem;">
                                <i class="bi bi-pin-map-fill"></i>
                            </div>
                            <div>
                                <div class="badge-status badge-available mb-1">
                                    <span class="status-dot"></span> Active Stall Hold
                                </div>
                                <h3 class="fs-4 fw-bold text-white mb-1">
                                    Slot <%= currentActiveRes.getSlotNumber() %> &bull; <%= currentActiveRes.getFloor() %> (<%= currentActiveRes.getParkingArea() %>)
                                </h3>
                                <div class="small text-secondary">
                                    Code: <strong class="text-info font-monospace"><%= currentActiveRes.getReservationCode() %></strong> |
                                    Window: <strong class="text-white"><%= DateTimeUtil.formatTime(currentActiveRes.getStartTime()) %> - <%= DateTimeUtil.formatTime(currentActiveRes.getEndTime()) %></strong>
                                    (<%= DateTimeUtil.formatDate(currentActiveRes.getReservationDate()) %>)
                                </div>
                            </div>
                        </div>
                        <div class="d-flex gap-2">
                            <a href="${pageContext.request.contextPath}/reservation/confirmation?code=<%= currentActiveRes.getReservationCode() %>" class="btn-smart-primary btn-sm">
                                <i class="bi bi-qr-code me-1"></i> Open Pass
                            </a>
                            <a href="${pageContext.request.contextPath}/reservation/status" class="btn-smart-outline btn-sm">
                                Manage Hold
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        <% } %>

        <!-- Quick Action Cards Grid -->
        <div class="row g-3 mb-5">
            <div class="col-md-3 col-6">
                <a href="${pageContext.request.contextPath}/slots" class="glass-card d-block text-center h-100 p-4">
                    <i class="bi bi-search fs-2 mb-2" style="color: var(--cyan-accent);"></i>
                    <h5 class="fs-6 text-white mb-1">Find Parking</h5>
                    <p class="small text-secondary mb-0">Browse real-time stalls</p>
                </a>
            </div>

            <div class="col-md-3 col-6">
                <a href="${pageContext.request.contextPath}/reserve" class="glass-card d-block text-center h-100 p-4">
                    <i class="bi bi-calendar-plus fs-2 mb-2 text-success"></i>
                    <h5 class="fs-6 text-white mb-1">Reserve Slot</h5>
                    <p class="small text-secondary mb-0">Book guaranteed bay</p>
                </a>
            </div>

            <div class="col-md-3 col-6">
                <a href="${pageContext.request.contextPath}/reservation/status" class="glass-card d-block text-center h-100 p-4">
                    <i class="bi bi-clock-history fs-2 mb-2 text-warning"></i>
                    <h5 class="fs-6 text-white mb-1">My Reservations</h5>
                    <p class="small text-secondary mb-0">Track active passes</p>
                </a>
            </div>

            <div class="col-md-3 col-6">
                <a href="${pageContext.request.contextPath}/profile" class="glass-card d-block text-center h-100 p-4">
                    <i class="bi bi-person-gear fs-2 mb-2 text-info"></i>
                    <h5 class="fs-6 text-white mb-1">Driver Profile</h5>
                    <p class="small text-secondary mb-0">Vehicles & settings</p>
                </a>
            </div>
        </div>

        <!-- Recent Reservations Preview -->
        <div class="glass-card">
            <div class="d-flex justify-content-between align-items-center mb-3">
                <h4 class="fs-5 text-white mb-0">Recent Parking Activity</h4>
                <a href="${pageContext.request.contextPath}/reservation/history" class="small text-cyan" style="color: var(--cyan-accent);">View All History &rarr;</a>
            </div>

            <div class="table-responsive">
                <table class="table-smart mb-0">
                    <thead>
                        <tr>
                            <th>Pass Code</th>
                            <th>Stall</th>
                            <th>Floor</th>
                            <th>Date</th>
                            <th>Time Window</th>
                            <th>Status</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% 
                            int limit = Math.min(userReservations.size(), 5);
                            if (limit > 0) {
                                for (int i = 0; i < limit; i++) {
                                    Reservation r = userReservations.get(i);
                        %>
                            <tr>
                                <td><span class="font-monospace text-info"><%= r.getReservationCode() %></span></td>
                                <td><span class="fw-bold text-white font-monospace"><%= r.getSlotNumber() %></span></td>
                                <td><%= r.getFloor() %></td>
                                <td><%= DateTimeUtil.formatDate(r.getReservationDate()) %></td>
                                <td><%= DateTimeUtil.formatTime(r.getStartTime()) %> - <%= DateTimeUtil.formatTime(r.getEndTime()) %></td>
                                <td>
                                    <% if ("Confirmed".equalsIgnoreCase(r.getStatus()) || "Active".equalsIgnoreCase(r.getStatus())) { %>
                                        <span class="badge-status badge-available"><span class="status-dot"></span> <%= r.getStatus() %></span>
                                    <% } else if ("Cancelled".equalsIgnoreCase(r.getStatus())) { %>
                                        <span class="badge-status badge-maintenance"><span class="status-dot"></span> Cancelled</span>
                                    <% } else { %>
                                        <span class="badge-status badge-occupied"><span class="status-dot"></span> <%= r.getStatus() %></span>
                                    <% } %>
                                </td>
                            </tr>
                        <% 
                                }
                            } else { 
                        %>
                            <tr>
                                <td colspan="6" class="text-center py-4 text-secondary">
                                    No past parking trips yet. Use the Reserve Slot button to make your first booking!
                                </td>
                            </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</main>

<jsp:include page="includes/footer.jsp"/>
