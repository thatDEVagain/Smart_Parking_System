<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List, com.smartparking.model.ParkingSlot, com.smartparking.model.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp?error=unauthorized");
        return;
    }

    ParkingSlot selectedSlot = (ParkingSlot) request.getAttribute("slot");
    List<ParkingSlot> allSlots = (List<ParkingSlot>) request.getAttribute("allSlots");
    if (allSlots == null) {
        allSlots = new com.smartparking.dao.ParkingSlotDAO().getAvailableSlots();
    }
%>
<jsp:include page="includes/header.jsp">
    <jsp:param name="title" value="Reserve Parking Bay - Smart Parking"/>
</jsp:include>
<jsp:include page="includes/navbar.jsp"/>

<main class="py-5">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-xl-10 col-lg-11">
                <div class="double-bezel-card">
                    <div class="double-bezel-inner p-0 overflow-hidden">
                        <div class="row g-0">
                            <!-- Left: Reservation Form -->
                            <div class="col-lg-7 p-4 p-md-5">
                                <div class="d-flex align-items-center gap-2 mb-3">
                                    <div class="brand-icon-box" style="width: 34px; height: 34px; font-size: 1rem;">
                                        <i class="bi bi-calendar-check-fill"></i>
                                    </div>
                                    <span class="fs-5 fw-bold text-white">Stall Reservation Engine</span>
                                </div>
                                <h2 class="fs-3 fw-bold mb-2">Book Your Reserved Bay</h2>
                                <p class="text-secondary small mb-4">
                                    Select your parking time window. Our concurrency engine guarantees your slot is held exclusively for you with zero double-booking overlap.
                                </p>

                                <jsp:include page="includes/alerts.jsp"/>

                                <form action="${pageContext.request.contextPath}/reserve" method="post" id="reserveSlotForm">
                                    <!-- Slot Selection -->
                                    <div class="mb-3">
                                        <label class="form-label" for="slotId">Select Parking Slot</label>
                                        <select class="form-select" id="slotId" name="slotId" required>
                                            <% if (selectedSlot != null) { %>
                                                <option value="<%= selectedSlot.getId() %>" selected>
                                                    <%= selectedSlot.getSlotNumber() %> - <%= selectedSlot.getFloor() %> (<%= selectedSlot.getParkingArea() %>) [<%= selectedSlot.getVehicleType() %> - <%= selectedSlot.getSlotType() %>]
                                                </option>
                                            <% } %>
                                            <% for (ParkingSlot s : allSlots) { 
                                                if (selectedSlot != null && s.getId() == selectedSlot.getId()) continue;
                                            %>
                                                <option value="<%= s.getId() %>">
                                                    <%= s.getSlotNumber() %> - <%= s.getFloor() %> (<%= s.getParkingArea() %>) [<%= s.getVehicleType() %> - <%= s.getSlotType() %>]
                                                </option>
                                            <% } %>
                                        </select>
                                    </div>

                                    <div class="row g-3 mb-3">
                                        <!-- Vehicle Plate Number -->
                                        <div class="col-md-6">
                                            <label class="form-label" for="vehicleNumber">Vehicle Plate Number</label>
                                            <input type="text" class="form-control" id="vehicleNumber" name="vehicleNumber" 
                                                   value="<%= user.getVehicleNumber() != null ? user.getVehicleNumber() : "" %>" 
                                                   placeholder="e.g. ABC-1234" required>
                                        </div>

                                        <!-- Vehicle Type -->
                                        <div class="col-md-6">
                                            <label class="form-label" for="vehicleType">Vehicle Class</label>
                                            <select class="form-select" id="vehicleType" name="vehicleType" required>
                                                <option value="Car" <%= "Car".equalsIgnoreCase(user.getVehicleType()) ? "selected" : "" %>>Car / Sedan / SUV</option>
                                                <option value="EV" <%= "EV".equalsIgnoreCase(user.getVehicleType()) ? "selected" : "" %>>Electric Vehicle (EV)</option>
                                                <option value="Bike" <%= "Bike".equalsIgnoreCase(user.getVehicleType()) ? "selected" : "" %>>Motorcycle / Two-Wheeler</option>
                                            </select>
                                        </div>
                                    </div>

                                    <div class="row g-3 mb-3">
                                        <!-- Reservation Date -->
                                        <div class="col-md-4">
                                            <label class="form-label" for="reservationDate">Booking Date</label>
                                            <input type="date" class="form-control" id="reservationDate" name="reservationDate" required>
                                        </div>

                                        <!-- Start Time -->
                                        <div class="col-md-4">
                                            <label class="form-label" for="startTime">Arrival (Start)</label>
                                            <input type="time" class="form-control" id="startTime" name="startTime" required>
                                        </div>

                                        <!-- End Time -->
                                        <div class="col-md-4">
                                            <label class="form-label" for="endTime">Departure (End)</label>
                                            <input type="time" class="form-control" id="endTime" name="endTime" required>
                                        </div>
                                    </div>

                                    <!-- Optional Notes -->
                                    <div class="mb-4">
                                        <label class="form-label" for="notes">Notes / Special Instructions (Optional)</label>
                                        <input type="text" class="form-control" id="notes" name="notes" 
                                               placeholder="e.g. Fast charger needed, attending conference in Tower B">
                                    </div>

                                    <div class="p-3 rounded mb-4" style="background: rgba(0, 245, 212, 0.05); border: 1px solid rgba(0, 245, 212, 0.2);">
                                        <div class="d-flex align-items-center gap-2 text-white small fw-bold mb-1">
                                            <i class="bi bi-shield-lock-fill" style="color: var(--cyan-accent);"></i> ACID Overlap Protection Active
                                        </div>
                                        <div class="small text-secondary">
                                            If another driver attempts to reserve the identical stall for any intersecting minute, the system immediately rejects the overlap and reserves this bay for you.
                                        </div>
                                    </div>

                                    <button type="submit" class="btn-smart-primary w-100 justify-content-center py-2">
                                        <span>Confirm & Generate Digital Pass</span>
                                        <i class="bi bi-check2-circle fs-5 ms-1"></i>
                                    </button>
                                </form>
                            </div>

                            <!-- Right: Visual -->
                            <div class="col-lg-5 d-none d-lg-block position-relative">
                                <img src="${pageContext.request.contextPath}/images/reservation/reserve.jpg" 
                                     alt="Reserve Parking Stall" class="w-100 h-100" style="object-fit: cover;">
                                <div class="position-absolute bottom-0 start-0 end-0 p-4" style="background: linear-gradient(transparent, rgba(6, 11, 20, 0.95));">
                                    <h4 class="fs-5 text-white mb-1">Reserve Ahead of Arrival</h4>
                                    <p class="text-secondary small mb-0">No more circling parking decks. Drive straight to your illuminated, ready bay.</p>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</main>

<jsp:include page="includes/footer.jsp"/>
