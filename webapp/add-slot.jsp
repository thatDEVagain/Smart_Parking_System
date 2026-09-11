<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<jsp:include page="includes/header.jsp">
    <jsp:param name="title" value="Register Parking Stall - Admin Console"/>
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
        <a href="${pageContext.request.contextPath}/add-slot.jsp" class="sidebar-link active">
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
        <div class="max-w-700 mx-auto">
            <div class="d-flex align-items-center justify-content-between mb-4">
                <div>
                    <h1 class="fs-2 fw-bold text-white mb-1">Add New Parking Bay</h1>
                    <p class="text-secondary small mb-0">Register a newly provisioned stall into the facility database.</p>
                </div>
                <a href="${pageContext.request.contextPath}/admin/slots" class="btn-smart-outline btn-sm">
                    <i class="bi bi-arrow-left"></i> Back to Slots
                </a>
            </div>

            <jsp:include page="includes/alerts.jsp"/>

            <div class="double-bezel-card">
                <div class="double-bezel-inner">
                    <form action="${pageContext.request.contextPath}/admin/slots" method="post">
                        <input type="hidden" name="action" value="add">

                        <div class="row g-3 mb-3">
                            <div class="col-md-6">
                                <label class="form-label" for="slotNumber">Stall ID / Number</label>
                                <input type="text" class="form-control font-monospace fw-bold" id="slotNumber" name="slotNumber" 
                                       placeholder="e.g. G-07, F1-07, B1-05" required autofocus>
                                <div class="text-muted" style="font-size: 0.72rem; margin-top: 2px;">Must be unique across the entire facility.</div>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label" for="parkingArea">Parking Wing / Section</label>
                                <input type="text" class="form-control" id="parkingArea" name="parkingArea" 
                                       placeholder="e.g. North Wing, East Wing, Executive Deck" required>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label" for="floor">Facility Floor Level</label>
                                <select class="form-select" id="floor" name="floor" required>
                                    <option value="Ground Floor">Ground Floor</option>
                                    <option value="1st Floor">1st Floor</option>
                                    <option value="2nd Floor">2nd Floor</option>
                                    <option value="Basement 1">Basement 1</option>
                                    <option value="Basement 2">Basement 2</option>
                                    <option value="Rooftop Deck">Rooftop Deck</option>
                                </select>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label" for="vehicleType">Permitted Vehicle Class</label>
                                <select class="form-select" id="vehicleType" name="vehicleType" required>
                                    <option value="Car">Car / Sedan / SUV</option>
                                    <option value="EV">Electric Vehicle (EV)</option>
                                    <option value="Bike">Motorcycle / Bike</option>
                                </select>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label" for="slotType">Stall Specification</label>
                                <select class="form-select" id="slotType" name="slotType" required>
                                    <option value="Standard">Standard</option>
                                    <option value="Compact">Compact</option>
                                    <option value="EV Charging">EV Fast Charging</option>
                                    <option value="Disabled">Accessible / Disabled</option>
                                    <option value="VIP">Executive VIP</option>
                                </select>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label" for="status">Initial Status</label>
                                <select class="form-select" id="status" name="status" required>
                                    <option value="Available">Available (Ready for Booking)</option>
                                    <option value="Occupied">Occupied (Physically filled)</option>
                                    <option value="Reserved">Reserved</option>
                                    <option value="Maintenance">Maintenance (Offline)</option>
                                </select>
                            </div>
                        </div>

                        <div class="mb-4">
                            <label class="form-label" for="description">Stall Description & Sensor Details</label>
                            <textarea class="form-control" id="description" name="description" rows="3" 
                                      placeholder="e.g. Equipped with 22kW fast charger, overhead LED indicator, near Elevator 2..."></textarea>
                        </div>

                        <div class="d-flex gap-2">
                            <button type="submit" class="btn-smart-primary btn-sm px-4">
                                <i class="bi bi-check2-circle me-1"></i> Register Parking Bay
                            </button>
                            <a href="${pageContext.request.contextPath}/admin/slots" class="btn-smart-outline btn-sm">
                                Cancel
                            </a>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

<jsp:include page="includes/footer.jsp"/>
