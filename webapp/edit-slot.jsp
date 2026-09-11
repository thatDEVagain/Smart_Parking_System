<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.smartparking.model.ParkingSlot" %>
<%
    ParkingSlot slot = (ParkingSlot) request.getAttribute("slot");
    if (slot == null) {
        response.sendRedirect(request.getContextPath() + "/admin/slots");
        return;
    }
%>
<jsp:include page="includes/header.jsp">
    <jsp:param name="title" value="Edit Parking Stall - Admin Console"/>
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
        <div class="max-w-700 mx-auto">
            <div class="d-flex align-items-center justify-content-between mb-4">
                <div>
                    <h1 class="fs-2 fw-bold text-white mb-1">Edit Parking Bay <%= slot.getSlotNumber() %></h1>
                    <p class="text-secondary small mb-0">Modify allocation specifications, maintenance state, or notes.</p>
                </div>
                <a href="${pageContext.request.contextPath}/admin/slots" class="btn-smart-outline btn-sm">
                    <i class="bi bi-arrow-left"></i> Back to Slots
                </a>
            </div>

            <jsp:include page="includes/alerts.jsp"/>

            <div class="double-bezel-card">
                <div class="double-bezel-inner">
                    <form action="${pageContext.request.contextPath}/admin/slots" method="post">
                        <input type="hidden" name="action" value="update">
                        <input type="hidden" name="id" value="<%= slot.getId() %>">

                        <div class="row g-3 mb-3">
                            <div class="col-md-6">
                                <label class="form-label">Stall Number</label>
                                <input type="text" class="form-control font-monospace fw-bold text-info" value="<%= slot.getSlotNumber() %>" disabled>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label" for="parkingArea">Parking Section / Wing</label>
                                <input type="text" class="form-control" id="parkingArea" name="parkingArea" 
                                       value="<%= slot.getParkingArea() %>" required>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label" for="floor">Floor Level</label>
                                <select class="form-select" id="floor" name="floor" required>
                                    <option value="Ground Floor" <%= "Ground Floor".equalsIgnoreCase(slot.getFloor()) ? "selected" : "" %>>Ground Floor</option>
                                    <option value="1st Floor" <%= "1st Floor".equalsIgnoreCase(slot.getFloor()) ? "selected" : "" %>>1st Floor</option>
                                    <option value="2nd Floor" <%= "2nd Floor".equalsIgnoreCase(slot.getFloor()) ? "selected" : "" %>>2nd Floor</option>
                                    <option value="Basement 1" <%= "Basement 1".equalsIgnoreCase(slot.getFloor()) ? "selected" : "" %>>Basement 1</option>
                                    <option value="Basement 2" <%= "Basement 2".equalsIgnoreCase(slot.getFloor()) ? "selected" : "" %>>Basement 2</option>
                                    <option value="Rooftop Deck" <%= "Rooftop Deck".equalsIgnoreCase(slot.getFloor()) ? "selected" : "" %>>Rooftop Deck</option>
                                </select>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label" for="vehicleType">Vehicle Class</label>
                                <select class="form-select" id="vehicleType" name="vehicleType" required>
                                    <option value="Car" <%= "Car".equalsIgnoreCase(slot.getVehicleType()) ? "selected" : "" %>>Car / Sedan / SUV</option>
                                    <option value="EV" <%= "EV".equalsIgnoreCase(slot.getVehicleType()) ? "selected" : "" %>>Electric Vehicle (EV)</option>
                                    <option value="Bike" <%= "Bike".equalsIgnoreCase(slot.getVehicleType()) ? "selected" : "" %>>Motorcycle / Bike</option>
                                </select>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label" for="slotType">Stall Type</label>
                                <select class="form-select" id="slotType" name="slotType" required>
                                    <option value="Standard" <%= "Standard".equalsIgnoreCase(slot.getSlotType()) ? "selected" : "" %>>Standard</option>
                                    <option value="Compact" <%= "Compact".equalsIgnoreCase(slot.getSlotType()) ? "selected" : "" %>>Compact</option>
                                    <option value="EV Charging" <%= "EV Charging".equalsIgnoreCase(slot.getSlotType()) ? "selected" : "" %>>EV Fast Charging</option>
                                    <option value="Disabled" <%= "Disabled".equalsIgnoreCase(slot.getSlotType()) ? "selected" : "" %>>Accessible / Disabled</option>
                                    <option value="VIP" <%= "VIP".equalsIgnoreCase(slot.getSlotType()) ? "selected" : "" %>>Executive VIP</option>
                                </select>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label" for="status">Bay Status</label>
                                <select class="form-select" id="status" name="status" required>
                                    <option value="Available" <%= "Available".equalsIgnoreCase(slot.getStatus()) ? "selected" : "" %>>Available</option>
                                    <option value="Occupied" <%= "Occupied".equalsIgnoreCase(slot.getStatus()) ? "selected" : "" %>>Occupied</option>
                                    <option value="Reserved" <%= "Reserved".equalsIgnoreCase(slot.getStatus()) ? "selected" : "" %>>Reserved</option>
                                    <option value="Maintenance" <%= "Maintenance".equalsIgnoreCase(slot.getStatus()) ? "selected" : "" %>>Maintenance</option>
                                </select>
                            </div>
                        </div>

                        <div class="mb-4">
                            <label class="form-label" for="description">Description</label>
                            <textarea class="form-control" id="description" name="description" rows="3"><%= slot.getDescription() != null ? slot.getDescription() : "" %></textarea>
                        </div>

                        <div class="d-flex gap-2">
                            <button type="submit" class="btn-smart-primary btn-sm px-4">
                                <i class="bi bi-floppy-fill me-1"></i> Update Slot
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
