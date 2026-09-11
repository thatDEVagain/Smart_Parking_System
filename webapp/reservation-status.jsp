<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List, com.smartparking.model.Reservation, com.smartparking.util.DateTimeUtil" %>
<%
    List<Reservation> userRes = (List<Reservation>) request.getAttribute("reservations");
    if (userRes == null) {
        com.smartparking.model.User u = (com.smartparking.model.User) session.getAttribute("user");
        if (u != null) {
            userRes = new com.smartparking.dao.ReservationDAO().getUserReservations(u.getId());
        }
    }
%>
<jsp:include page="includes/header.jsp">
    <jsp:param name="title" value="My Active Reservation - Smart Parking"/>
</jsp:include>
<jsp:include page="includes/navbar.jsp"/>

<main class="py-5">
    <div class="container">
        <div class="d-flex flex-column flex-md-row justify-content-between align-items-md-center gap-3 mb-4">
            <div>
                <span class="hero-tag mb-2">Live Session Tracker</span>
                <h1 class="fs-2 fw-bold mb-1">Active & Upcoming Passes</h1>
                <p class="text-secondary small mb-0">Monitor your active parking stall holds, arrival time windows, or cancel if your schedule changes.</p>
            </div>
            <a href="${pageContext.request.contextPath}/reserve" class="btn-smart-primary btn-sm">
                <i class="bi bi-plus-circle-fill"></i> New Booking
            </a>
        </div>

        <jsp:include page="includes/alerts.jsp"/>

        <% 
            boolean hasActive = false;
            if (userRes != null && !userRes.isEmpty()) {
                for (Reservation r : userRes) {
                    if ("Confirmed".equalsIgnoreCase(r.getStatus()) || "Active".equalsIgnoreCase(r.getStatus()) || "Pending".equalsIgnoreCase(r.getStatus())) {
                        hasActive = true;
        %>
            <div class="double-bezel-card mb-4">
                <div class="double-bezel-inner">
                    <div class="row align-items-center g-4">
                        <div class="col-lg-3 col-md-4 text-center border-end-md" style="border-color: var(--border-subtle) !important;">
                            <div class="text-secondary small text-uppercase">Assigned Stall</div>
                            <div class="display-4 fw-bold font-monospace" style="color: var(--cyan-accent);"><%= r.getSlotNumber() %></div>
                            <div class="badge-status badge-available mt-1">
                                <span class="status-dot"></span> <%= r.getStatus() %>
                            </div>
                        </div>

                        <div class="col-lg-6 col-md-8">
                            <div class="d-flex align-items-center gap-2 mb-2">
                                <span class="text-muted small">Pass Code:</span>
                                <span class="badge bg-dark border border-secondary text-info font-monospace"><%= r.getReservationCode() %></span>
                            </div>
                            <h3 class="fs-4 fw-bold text-white mb-2"><%= r.getFloor() %> &bull; <%= r.getParkingArea() %></h3>
                            <div class="d-flex flex-wrap gap-4 text-secondary small mb-3">
                                <div><i class="bi bi-car-front text-white me-1"></i> Plate: <strong class="text-white"><%= r.getVehicleNumber() %></strong> (<%= r.getVehicleType() %>)</div>
                                <div><i class="bi bi-calendar text-white me-1"></i> Date: <strong class="text-white"><%= DateTimeUtil.formatDate(r.getReservationDate()) %></strong></div>
                                <div><i class="bi bi-clock text-white me-1"></i> Window: <strong class="text-white"><%= DateTimeUtil.formatTime(r.getStartTime()) %> - <%= DateTimeUtil.formatTime(r.getEndTime()) %></strong></div>
                            </div>
                            <% if (r.getNotes() != null && !r.getNotes().trim().isEmpty()) { %>
                                <div class="small text-muted fst-italic">Note: "<%= r.getNotes() %>"</div>
                            <% } %>
                        </div>

                        <div class="col-lg-3 text-lg-end">
                            <div class="d-flex flex-column gap-2">
                                <a href="${pageContext.request.contextPath}/reservation/confirmation?code=<%= r.getReservationCode() %>" 
                                   class="btn-smart-primary btn-sm justify-content-center">
                                    <i class="bi bi-qr-code me-1"></i> View Digital Pass
                                </a>
                                <form action="${pageContext.request.contextPath}/reservation/cancel" method="post" 
                                      onsubmit="return confirm('Are you sure you want to cancel this reservation? Your stall will immediately be released to the available pool.');">
                                    <input type="hidden" name="id" value="<%= r.getId() %>">
                                    <button type="submit" class="btn btn-outline-danger btn-sm w-100 rounded-pill">
                                        <i class="bi bi-x-circle me-1"></i> Cancel Reservation
                                    </button>
                                </form>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        <% 
                    }
                }
            }
            if (!hasActive) {
        %>
            <div class="glass-card text-center py-5">
                <i class="bi bi-calendar-x text-muted fs-1 mb-3"></i>
                <h3 class="fs-4 text-white">No Active Reservations</h3>
                <p class="text-secondary small mb-4">You currently do not have any pending or active stall holds.</p>
                <a href="${pageContext.request.contextPath}/reserve" class="btn-smart-primary btn-sm">
                    Find and Reserve a Bay Now <i class="bi bi-arrow-right-short fs-5 ms-1"></i>
                </a>
            </div>
        <% } %>

        <div class="mt-4 text-center">
            <a href="${pageContext.request.contextPath}/reservation/history" class="text-secondary small">
                <i class="bi bi-journal-text me-1"></i> Looking for completed trips? View Past Booking History &rarr;
            </a>
        </div>
    </div>
</main>

<jsp:include page="includes/footer.jsp"/>
