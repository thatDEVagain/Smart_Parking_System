<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.smartparking.dao.ParkingSlotDAO, com.smartparking.dao.ReservationDAO, com.smartparking.model.DashboardStats, java.util.List, com.smartparking.model.ParkingSlot" %>
<%
    ParkingSlotDAO slotDAO = new ParkingSlotDAO();
    ReservationDAO resDAO = new ReservationDAO();
    DashboardStats stats = resDAO.getDashboardStats();
    List<ParkingSlot> featuredSlots = slotDAO.getAvailableSlots();
    if (featuredSlots.size() > 6) {
        featuredSlots = featuredSlots.subList(0, 6);
    }
%>
<jsp:include page="includes/header.jsp">
    <jsp:param name="title" value="Smart Parking Reservation System - Intelligent Bay Booking"/>
</jsp:include>
<jsp:include page="includes/navbar.jsp"/>

<main>
    <!-- Hero Section -->
    <section class="hero-section">
        <div class="container">
            <jsp:include page="includes/alerts.jsp"/>
            <div class="row align-items-center g-5">
                <div class="col-lg-6">
                    <div class="hero-tag">
                        <span class="status-dot" style="background: var(--cyan-accent); box-shadow: 0 0 8px var(--cyan-accent);"></span>
                        Live Smart City Parking Network
                    </div>
                    <h1 class="hero-title">
                        Park Faster. <br>
                        <span class="hero-gradient-text">Zero Guesswork.</span> <br>
                        Pre-book with IoT.
                    </h1>
                    <p class="hero-subtitle">
                        Real-time ultrasonic bay telemetry prevents duplicate bookings, guides your vehicle straight to your reserved stall, and eliminates city parking stress before departure.
                    </p>
                    <div class="d-flex flex-wrap gap-3 mb-4">
                        <a href="${pageContext.request.contextPath}/reserve" class="btn-smart-primary">
                            <span>Reserve Your Slot</span>
                            <span class="btn-pill-icon"><i class="bi bi-arrow-right-short"></i></span>
                        </a>
                        <a href="${pageContext.request.contextPath}/slots" class="btn-smart-outline">
                            <i class="bi bi-geo-alt"></i> Browse Live Bays
                        </a>
                    </div>
                    <!-- Mini Live Metric Counter -->
                    <div class="d-flex align-items-center gap-4 pt-3 border-top" style="border-color: var(--border-subtle) !important;">
                        <div>
                            <div class="fs-4 fw-bold" style="color: var(--status-available);"><%= stats.getAvailableSlots() %> Bays</div>
                            <div class="text-secondary small">Ready Now</div>
                        </div>
                        <div class="border-start ps-4" style="border-color: var(--border-subtle) !important;">
                            <div class="fs-4 fw-bold text-white"><%= stats.getTotalSlots() %> Total</div>
                            <div class="text-secondary small">Monitored Slots</div>
                        </div>
                        <div class="border-start ps-4" style="border-color: var(--border-subtle) !important;">
                            <div class="fs-4 fw-bold" style="color: var(--cyan-accent);"><%= stats.getTotalReservations() %>+</div>
                            <div class="text-secondary small">Completed Trips</div>
                        </div>
                    </div>
                </div>
                <div class="col-lg-6">
                    <div class="double-bezel-card">
                        <div class="double-bezel-inner p-0 overflow-hidden" style="border-radius: calc(var(--radius-xl) - 8px);">
                            <img src="${pageContext.request.contextPath}/images/hero/smart-parking-hero.jpg" 
                                 alt="Smart Parking Facility" class="img-fluid w-100" style="object-fit: cover; min-height: 380px; max-height: 440px;">
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Real-Time Slot Availability Quick Grid -->
    <section class="py-5" style="background: rgba(11, 19, 43, 0.4);">
        <div class="container">
            <div class="d-flex flex-column flex-md-row justify-content-between align-items-md-end mb-4">
                <div>
                    <span class="text-uppercase small fw-bold" style="color: var(--cyan-accent); letter-spacing: 0.1em;">Live Availability</span>
                    <h2 class="fs-2 mb-1">Featured Available Parking Bays</h2>
                    <p class="text-secondary small mb-0">Ultrasonic loop sensors confirm real-time vacancy. Reserve immediately to hold your slot.</p>
                </div>
                <a href="${pageContext.request.contextPath}/slots" class="btn-smart-outline btn-sm mt-3 mt-md-0">
                    View All <%= stats.getTotalSlots() %> Slots <i class="bi bi-arrow-right ms-1"></i>
                </a>
            </div>

            <div class="slot-grid">
                <% for (ParkingSlot slot : featuredSlots) { %>
                    <div class="slot-card status-<%= slot.getStatus() %>">
                        <div>
                            <div class="d-flex justify-content-between align-items-start mb-2">
                                <span class="slot-number-badge"><%= slot.getSlotNumber() %></span>
                                <span class="badge-status badge-available">
                                    <span class="status-dot"></span> <%= slot.getStatus() %>
                                </span>
                            </div>
                            <div class="small text-secondary mb-1">
                                <i class="bi bi-building me-1"></i> <%= slot.getFloor() %> &bull; <%= slot.getParkingArea() %>
                            </div>
                            <div class="small text-muted mb-3">
                                <i class="bi bi-car-front me-1"></i> <%= slot.getVehicleType() %> (<%= slot.getSlotType() %>)
                            </div>
                            <p class="small text-secondary text-truncate" title="<%= slot.getDescription() %>">
                                <%= slot.getDescription() != null ? slot.getDescription() : "Equipped with automated IoT sensor tracking" %>
                            </p>
                        </div>
                        <div class="pt-3 border-top" style="border-color: var(--border-subtle) !important;">
                            <a href="${pageContext.request.contextPath}/reserve?slotId=<%= slot.getId() %>" class="btn-smart-primary btn-sm w-100 justify-content-center">
                                Reserve <%= slot.getSlotNumber() %> <i class="bi bi-calendar-check-fill ms-1"></i>
                            </a>
                        </div>
                    </div>
                <% } %>
            </div>
        </div>
    </section>

    <!-- System Features & Technology -->
    <section class="py-5">
        <div class="container py-4">
            <div class="text-center max-w-700 mx-auto mb-5">
                <span class="hero-tag">Enterprise Architecture</span>
                <h2 class="fs-1 mb-3">Engineered for Zero Booking Conflicts</h2>
                <p class="text-secondary">
                    Designed from the ground up with ACID database transactions, strict mathematical interval overlap validation, and instant hardware status synchronisation.
                </p>
            </div>

            <div class="row g-4">
                <div class="col-lg-4 col-md-6">
                    <div class="glass-card h-100">
                        <div class="kpi-icon-box kpi-icon-available mb-3">
                            <i class="bi bi-cpu-fill"></i>
                        </div>
                        <h4 class="fs-5 mb-2">IoT Ground Sensors</h4>
                        <p class="text-secondary small mb-0">
                            Embedded wireless magnetic pucks detect vehicle presence and reflect bay occupancy in milliseconds, maintaining a truthful digital twin of the lot.
                        </p>
                    </div>
                </div>

                <div class="col-lg-4 col-md-6">
                    <div class="glass-card h-100">
                        <div class="kpi-icon-box kpi-icon-total mb-3">
                            <i class="bi bi-shield-check"></i>
                        </div>
                        <h4 class="fs-5 mb-2">Conflict Prevention Engine</h4>
                        <p class="text-secondary small mb-0">
                            Our server-side transactional engine locks slot availability during booking, ensuring two drivers can never hold overlapping timeframes.
                        </p>
                    </div>
                </div>

                <div class="col-lg-4 col-md-6">
                    <div class="glass-card h-100">
                        <div class="kpi-icon-box kpi-icon-reserved mb-3">
                            <i class="bi bi-qr-code"></i>
                        </div>
                        <h4 class="fs-5 mb-2">Instant Digital Parking Pass</h4>
                        <p class="text-secondary small mb-0">
                            Upon confirmation, drivers receive a digital pass with a unique reservation code and printable receipt for seamless barrier gate entry.
                        </p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Visual Showcase Banner -->
    <section class="py-5" style="background: rgba(15, 23, 42, 0.6); border-top: 1px solid var(--border-subtle); border-bottom: 1px solid var(--border-subtle);">
        <div class="container">
            <div class="row align-items-center g-5">
                <div class="col-lg-6 order-lg-2">
                    <span class="text-uppercase small fw-bold" style="color: var(--cyan-accent); letter-spacing: 0.1em;">Multi-Floor Telemetry</span>
                    <h2 class="fs-1 mb-3">Unified Bay Monitoring from Any Device</h2>
                    <p class="text-secondary mb-4">
                        Whether you are navigating in an electric vehicle needing Level 2 charging, a motorcycle seeking covered bays, or standard sedans, ParkSmart presents intuitive color-coded guides.
                    </p>
                    <ul class="list-unstyled d-flex flex-column gap-3 text-secondary mb-4">
                        <li class="d-flex align-items-center gap-2">
                            <i class="bi bi-check2-circle text-success fs-5"></i>
                            <span>Real-time color indicators: Green (Available), Amber (Reserved), Blue (Occupied).</span>
                        </li>
                        <li class="d-flex align-items-center gap-2">
                            <i class="bi bi-check2-circle text-success fs-5"></i>
                            <span>Floor-by-floor filtering across Ground, 1st Floor, 2nd Floor, and VIP bays.</span>
                        </li>
                        <li class="d-flex align-items-center gap-2">
                            <i class="bi bi-check2-circle text-success fs-5"></i>
                            <span>One-click cancellation with automated stall release back to the pool.</span>
                        </li>
                    </ul>
                    <a href="${pageContext.request.contextPath}/register.jsp" class="btn-smart-primary">
                        Create Free Driver Account <i class="bi bi-person-plus-fill ms-1"></i>
                    </a>
                </div>
                <div class="col-lg-6 order-lg-1">
                    <div class="double-bezel-card">
                        <div class="double-bezel-inner p-0 overflow-hidden">
                            <img src="${pageContext.request.contextPath}/images/parking/parking-overview.jpg" 
                                 alt="Parking Overview Map" class="img-fluid w-100" style="object-fit: cover;">
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>
</main>

<jsp:include page="includes/footer.jsp"/>
