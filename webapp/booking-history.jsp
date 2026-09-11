<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List, com.smartparking.model.Reservation, com.smartparking.util.DateTimeUtil" %>
<%
    List<Reservation> history = (List<Reservation>) request.getAttribute("reservations");
    if (history == null) {
        com.smartparking.model.User u = (com.smartparking.model.User) session.getAttribute("user");
        if (u != null) {
            history = new com.smartparking.dao.ReservationDAO().getUserReservations(u.getId());
        }
    }
%>
<jsp:include page="includes/header.jsp">
    <jsp:param name="title" value="Booking History - Smart Parking"/>
</jsp:include>
<jsp:include page="includes/navbar.jsp"/>

<main class="py-5">
    <div class="container">
        <div class="d-flex flex-column flex-md-row justify-content-between align-items-md-center gap-3 mb-4">
            <div>
                <span class="hero-tag mb-2">Driver Records</span>
                <h1 class="fs-2 fw-bold mb-1">My Parking Trip History</h1>
                <p class="text-secondary small mb-0">Detailed chronological record of all your parking stall reservations.</p>
            </div>
            <a href="${pageContext.request.contextPath}/reserve" class="btn-smart-primary btn-sm">
                <i class="bi bi-plus-circle-fill"></i> New Reservation
            </a>
        </div>

        <jsp:include page="includes/alerts.jsp"/>

        <div class="glass-card mb-4">
            <div class="table-responsive">
                <table class="table-smart mb-0">
                    <thead>
                        <tr>
                            <th>Pass Code</th>
                            <th>Stall</th>
                            <th>Location</th>
                            <th>Vehicle</th>
                            <th>Booking Date</th>
                            <th>Window</th>
                            <th>Status</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% if (history != null && !history.isEmpty()) { 
                            for (Reservation r : history) {
                        %>
                            <tr>
                                <td><span class="font-monospace fw-bold text-info"><%= r.getReservationCode() %></span></td>
                                <td><span class="fw-bold fs-5 text-white font-monospace"><%= r.getSlotNumber() %></span></td>
                                <td><%= r.getFloor() %> <br><span class="small text-secondary"><%= r.getParkingArea() %></span></td>
                                <td><%= r.getVehicleNumber() %> <br><span class="small text-muted"><%= r.getVehicleType() %></span></td>
                                <td><%= DateTimeUtil.formatDate(r.getReservationDate()) %></td>
                                <td><%= DateTimeUtil.formatTime(r.getStartTime()) %> - <%= DateTimeUtil.formatTime(r.getEndTime()) %></td>
                                <td>
                                    <% if ("Confirmed".equalsIgnoreCase(r.getStatus()) || "Active".equalsIgnoreCase(r.getStatus())) { %>
                                        <span class="badge-status badge-available"><span class="status-dot"></span> <%= r.getStatus() %></span>
                                    <% } else if ("Completed".equalsIgnoreCase(r.getStatus())) { %>
                                        <span class="badge-status badge-occupied"><span class="status-dot"></span> Completed</span>
                                    <% } else if ("Cancelled".equalsIgnoreCase(r.getStatus())) { %>
                                        <span class="badge-status badge-maintenance"><span class="status-dot"></span> Cancelled</span>
                                    <% } else { %>
                                        <span class="badge-status badge-reserved"><span class="status-dot"></span> <%= r.getStatus() %></span>
                                    <% } %>
                                </td>
                                <td>
                                    <div class="d-flex gap-2">
                                        <a href="${pageContext.request.contextPath}/reservation/confirmation?code=<%= r.getReservationCode() %>" 
                                           class="btn btn-sm btn-outline-info rounded-pill" title="View Pass">
                                            <i class="bi bi-ticket-detailed"></i>
                                        </a>
                                        <% if ("Confirmed".equalsIgnoreCase(r.getStatus()) || "Pending".equalsIgnoreCase(r.getStatus())) { %>
                                            <form action="${pageContext.request.contextPath}/reservation/cancel" method="post" 
                                                  onsubmit="return confirm('Cancel reservation for slot <%= r.getSlotNumber() %>?');">
                                                <input type="hidden" name="id" value="<%= r.getId() %>">
                                                <button type="submit" class="btn btn-sm btn-outline-danger rounded-pill" title="Cancel">
                                                    <i class="bi bi-x-circle"></i>
                                                </button>
                                            </form>
                                        <% } %>
                                    </div>
                                </td>
                            </tr>
                        <% 
                            }
                        } else { 
                        %>
                            <tr>
                                <td colspan="8" class="text-center py-4 text-secondary">
                                    No reservation history records found. Book your first parking stall!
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
