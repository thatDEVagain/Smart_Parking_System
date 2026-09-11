<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.smartparking.model.Reservation, com.smartparking.util.DateTimeUtil" %>
<%
    Reservation res = (Reservation) request.getAttribute("reservation");
    if (res == null) {
        response.sendRedirect(request.getContextPath() + "/user-dashboard.jsp");
        return;
    }
%>
<jsp:include page="includes/header.jsp">
    <jsp:param name="title" value="Reservation Confirmation - Smart Parking"/>
</jsp:include>
<jsp:include page="includes/navbar.jsp"/>

<main class="py-5">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-lg-8">
                <!-- Success Header -->
                <div class="text-center mb-4 no-print">
                    <div class="badge-status badge-available px-3 py-2 fs-6 mb-3">
                        <span class="status-dot"></span> Reservation Successfully Confirmed
                    </div>
                    <h1 class="fs-2 fw-bold text-white mb-2">Digital Parking Pass Issued</h1>
                    <p class="text-secondary small">Present this pass or scan the barrier barcode upon approaching the garage entry lane.</p>
                </div>

                <!-- Printable Digital Pass -->
                <div class="digital-ticket print-receipt mb-4">
                    <div class="d-flex justify-content-between align-items-center pb-3 border-bottom border-secondary mb-4">
                        <div class="d-flex align-items-center gap-2">
                            <div class="brand-icon-box" style="width: 32px; height: 32px; font-size: 1rem;">
                                <i class="bi bi-p-square-fill"></i>
                            </div>
                            <span class="fs-5 fw-bold text-white">ParkSmart Pass</span>
                        </div>
                        <span class="badge bg-success-subtle text-success border border-success-subtle px-3 py-1">
                            <%= res.getStatus() %>
                        </span>
                    </div>

                    <div class="text-center my-4">
                        <div class="text-muted small text-uppercase" style="letter-spacing: 0.1em;">Reservation Code</div>
                        <div class="fs-2 fw-bold font-monospace mt-1" style="color: var(--cyan-accent); letter-spacing: 0.05em;">
                            <%= res.getReservationCode() %>
                        </div>
                    </div>

                    <!-- Details Table -->
                    <div class="row g-3 py-3 border-top border-bottom border-secondary my-3">
                        <div class="col-6 col-md-3">
                            <div class="text-muted small">Assigned Slot</div>
                            <div class="fs-4 fw-bold text-white"><%= res.getSlotNumber() != null ? res.getSlotNumber() : "-" %></div>
                        </div>
                        <div class="col-6 col-md-3">
                            <div class="text-muted small">Floor / Wing</div>
                            <div class="text-white fw-bold"><%= res.getFloor() %> &bull; <%= res.getParkingArea() %></div>
                        </div>
                        <div class="col-6 col-md-3">
                            <div class="text-muted small">Vehicle Plate</div>
                            <div class="text-white fw-bold font-monospace"><%= res.getVehicleNumber() %></div>
                        </div>
                        <div class="col-6 col-md-3">
                            <div class="text-muted small">Vehicle Type</div>
                            <div class="text-white fw-bold"><%= res.getVehicleType() %></div>
                        </div>
                        <div class="col-6 col-md-6 mt-3">
                            <div class="text-muted small">Reservation Date</div>
                            <div class="text-white fw-bold"><%= DateTimeUtil.formatDate(res.getReservationDate()) %></div>
                        </div>
                        <div class="col-6 col-md-6 mt-3">
                            <div class="text-muted small">Time Window</div>
                            <div class="text-white fw-bold">
                                <%= DateTimeUtil.formatTime(res.getStartTime()) %> - <%= DateTimeUtil.formatTime(res.getEndTime()) %>
                            </div>
                        </div>
                    </div>

                    <!-- Barcode / QR Simulation -->
                    <div class="text-center pt-3">
                        <div class="qr-code-placeholder mb-2">
                            <i class="bi bi-qr-code text-dark" style="font-size: 5rem;"></i>
                        </div>
                        <div class="text-muted small font-monospace">SCAN AT BARRIER TERMINAL 4</div>
                    </div>

                    <% if (res.getNotes() != null && !res.getNotes().trim().isEmpty()) { %>
                        <div class="small text-secondary mt-3 text-center">
                            <strong>Driver Notes:</strong> <%= res.getNotes() %>
                        </div>
                    <% } %>
                </div>

                <!-- Action Controls -->
                <div class="d-flex flex-wrap justify-content-center gap-3 no-print">
                    <button type="button" onclick="window.print()" class="btn-smart-primary">
                        <i class="bi bi-printer-fill me-1"></i> Print / Save PDF Pass
                    </button>
                    <a href="${pageContext.request.contextPath}/reservation/status" class="btn-smart-outline">
                        <i class="bi bi-clock-history me-1"></i> View Live Status
                    </a>
                    <a href="${pageContext.request.contextPath}/user-dashboard.jsp" class="btn-smart-outline">
                        <i class="bi bi-house-door me-1"></i> Driver Dashboard
                    </a>
                </div>
            </div>
        </div>
    </div>
</main>

<jsp:include page="includes/footer.jsp"/>
