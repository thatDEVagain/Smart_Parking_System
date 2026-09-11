<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List, com.smartparking.model.ParkingSlot" %>
<%
    List<ParkingSlot> slots = (List<ParkingSlot>) request.getAttribute("slots");
    if (slots == null) {
        com.smartparking.dao.ParkingSlotDAO dao = new com.smartparking.dao.ParkingSlotDAO();
        slots = dao.getAllSlots();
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
    <jsp:param name="title" value="Available Parking Slots - Smart Parking"/>
</jsp:include>
<jsp:include page="includes/navbar.jsp"/>

<main class="py-5">
    <div class="container">
        <!-- Header Banner -->
        <div class="d-flex flex-column flex-md-row justify-content-between align-items-md-center gap-3 mb-4">
            <div>
                <span class="hero-tag mb-2">Live Telemetry Map</span>
                <h1 class="fs-2 fw-bold mb-1">Real-Time Parking Bays</h1>
                <p class="text-secondary small mb-0">Browse, filter, and inspect parking stall occupancy across all levels.</p>
            </div>
            <div class="d-flex gap-2">
                <a href="${pageContext.request.contextPath}/reserve" class="btn-smart-primary btn-sm">
                    <i class="bi bi-plus-circle-fill"></i> Instant Reserve
                </a>
            </div>
        </div>

        <jsp:include page="includes/alerts.jsp"/>

        <!-- Interactive Filter Bar -->
        <div class="glass-card mb-4">
            <div class="row g-3 align-items-center">
                <div class="col-lg-3 col-md-6">
                    <label class="form-label" for="searchSlotInput">Search Bay / Area</label>
                    <div class="input-group">
                        <span class="input-group-text bg-dark border-secondary text-secondary"><i class="bi bi-search"></i></span>
                        <input type="text" class="form-control" id="searchSlotInput" placeholder="e.g. G-01 or North Wing">
                    </div>
                </div>

                <div class="col-lg-3 col-md-6">
                    <label class="form-label" for="filterFloor">Filter by Floor</label>
                    <select class="form-select" id="filterFloor">
                        <option value="all">All Floors (Ground, 1st, 2nd, VIP)</option>
                        <% for (String f : floors) { %>
                            <option value="<%= f %>"><%= f %></option>
                        <% } %>
                    </select>
                </div>

                <div class="col-lg-3 col-md-6">
                    <label class="form-label" for="filterVehicle">Vehicle Type</label>
                    <select class="form-select" id="filterVehicle">
                        <option value="all">All Vehicle Classes</option>
                        <option value="Car">Sedan / SUV / Car</option>
                        <option value="EV">Electric Vehicle (EV Charging)</option>
                        <option value="Bike">Motorcycle / Two-Wheeler</option>
                    </select>
                </div>

                <div class="col-lg-3 col-md-6">
                    <label class="form-label" for="filterArea">Parking Wing / Area</label>
                    <select class="form-select" id="filterArea">
                        <option value="all">All Facility Wings</option>
                        <% for (String a : areas) { %>
                            <option value="<%= a %>"><%= a %></option>
                        <% } %>
                    </select>
                </div>
            </div>

            <!-- Floor Pill Buttons -->
            <div class="d-flex flex-wrap gap-2 pt-3 mt-3 border-top" style="border-color: var(--border-subtle) !important;">
                <span class="small text-secondary me-2 d-flex align-items-center"><i class="bi bi-layers me-1"></i> Quick Floor:</span>
                <button type="button" class="floor-tab-btn active" data-floor="all">All</button>
                <% for (String f : floors) { %>
                    <button type="button" class="floor-tab-btn" data-floor="<%= f %>"><%= f %></button>
                <% } %>
            </div>
        </div>

        <!-- Legend and Counter -->
        <div class="d-flex flex-wrap align-items-center justify-content-between gap-3 mb-4 p-3 rounded" style="background: rgba(11, 19, 43, 0.6); border: 1px solid var(--border-subtle);">
            <div class="d-flex flex-wrap align-items-center gap-3 small">
                <span class="text-secondary fw-bold">Live Status Legend:</span>
                <span class="badge-status badge-available"><span class="status-dot"></span> Available</span>
                <span class="badge-status badge-reserved"><span class="status-dot"></span> Reserved</span>
                <span class="badge-status badge-occupied"><span class="status-dot"></span> Occupied</span>
                <span class="badge-status badge-maintenance"><span class="status-dot"></span> Maintenance</span>
            </div>
            <div class="small text-secondary">
                Showing <strong id="visibleSlotsCount" class="text-white"><%= slots.size() %></strong> parking stalls
            </div>
        </div>

        <!-- Slot Grid -->
        <div class="slot-grid" id="slotContainer">
            <% for (ParkingSlot slot : slots) { %>
                <div class="slot-card slot-card-item status-<%= slot.getStatus() %>"
                     data-floor="<%= slot.getFloor() %>"
                     data-vehicle="<%= slot.getVehicleType() %>"
                     data-area="<%= slot.getParkingArea() %>"
                     data-number="<%= slot.getSlotNumber() %>">
                    <div>
                        <div class="d-flex justify-content-between align-items-start mb-2">
                            <span class="slot-number-badge"><%= slot.getSlotNumber() %></span>
                            <% if ("Available".equalsIgnoreCase(slot.getStatus())) { %>
                                <span class="badge-status badge-available"><span class="status-dot"></span> Available</span>
                            <% } else if ("Reserved".equalsIgnoreCase(slot.getStatus())) { %>
                                <span class="badge-status badge-reserved"><span class="status-dot"></span> Reserved</span>
                            <% } else if ("Occupied".equalsIgnoreCase(slot.getStatus())) { %>
                                <span class="badge-status badge-occupied"><span class="status-dot"></span> Occupied</span>
                            <% } else { %>
                                <span class="badge-status badge-maintenance"><span class="status-dot"></span> Maintenance</span>
                            <% } %>
                        </div>

                        <div class="small text-secondary mb-1">
                            <i class="bi bi-building me-1"></i> <%= slot.getFloor() %> &bull; <%= slot.getParkingArea() %>
                        </div>
                        <div class="small text-muted mb-2">
                            <i class="bi bi-car-front me-1"></i> <%= slot.getVehicleType() %> &bull; <span class="text-info"><%= slot.getSlotType() %></span>
                        </div>
                        <p class="small text-secondary" style="min-height: 38px;">
                            <%= slot.getDescription() != null ? slot.getDescription() : "Equipped with ground ultrasonic IoT sensor" %>
                        </p>
                    </div>

                    <div class="pt-3 border-top mt-2" style="border-color: var(--border-subtle) !important;">
                        <% if ("Available".equalsIgnoreCase(slot.getStatus())) { %>
                            <a href="${pageContext.request.contextPath}/reserve?slotId=<%= slot.getId() %>" class="btn-smart-primary btn-sm w-100 justify-content-center">
                                Reserve Slot <i class="bi bi-calendar2-check-fill ms-1"></i>
                            </a>
                        <% } else if ("Reserved".equalsIgnoreCase(slot.getStatus())) { %>
                            <button class="btn btn-sm btn-outline-warning w-100 disabled" disabled>
                                <i class="bi bi-clock-history me-1"></i> Currently Reserved
                            </button>
                        <% } else if ("Occupied".equalsIgnoreCase(slot.getStatus())) { %>
                            <button class="btn btn-sm btn-outline-secondary w-100 disabled" disabled>
                                <i class="bi bi-shield-fill-x me-1"></i> Bay Occupied
                            </button>
                        <% } else { %>
                            <button class="btn btn-sm btn-outline-danger w-100 disabled" disabled>
                                <i class="bi bi-cone-striped me-1"></i> Sensor Maintenance
                            </button>
                        <% } %>
                    </div>
                </div>
            <% } %>
        </div>

        <div id="noSlotsFoundMessage" class="glass-card text-center py-5 mt-4" style="display: none;">
            <i class="bi bi-exclamation-circle text-muted fs-1 mb-3"></i>
            <h4 class="text-white">No Matching Parking Bays</h4>
            <p class="text-secondary small mb-0">Try clearing your filters or selecting a different level.</p>
        </div>
    </div>
</main>

<jsp:include page="includes/footer.jsp"/>
