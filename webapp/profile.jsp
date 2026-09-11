<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.smartparking.model.User" %>
<%
    User user = (User) request.getAttribute("user");
    if (user == null) {
        user = (User) session.getAttribute("user");
    }
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp?error=unauthorized");
        return;
    }
%>
<jsp:include page="includes/header.jsp">
    <jsp:param name="title" value="My Profile - Smart Parking"/>
</jsp:include>
<jsp:include page="includes/navbar.jsp"/>

<main class="py-5">
    <div class="container">
        <div class="d-flex flex-column flex-md-row justify-content-between align-items-md-center gap-3 mb-4">
            <div>
                <span class="hero-tag mb-2">Account Settings</span>
                <h1 class="fs-2 fw-bold mb-1">Driver Profile & Vehicle Information</h1>
                <p class="text-secondary small mb-0">Update contact details, registered plate number, and security credentials.</p>
            </div>
        </div>

        <jsp:include page="includes/alerts.jsp"/>

        <div class="row g-4">
            <!-- Left: Profile Details -->
            <div class="col-lg-7">
                <div class="double-bezel-card h-100">
                    <div class="double-bezel-inner">
                        <div class="d-flex align-items-center gap-3 mb-4">
                            <div class="brand-icon-box" style="width: 48px; height: 48px; font-size: 1.5rem;">
                                <i class="bi bi-person-fill"></i>
                            </div>
                            <div>
                                <h3 class="fs-5 text-white fw-bold mb-0"><%= user.getName() %></h3>
                                <div class="small text-secondary">Username: @<%= user.getUsername() %></div>
                            </div>
                        </div>

                        <form action="${pageContext.request.contextPath}/profile" method="post">
                            <input type="hidden" name="action" value="updateProfile">
                            <div class="row g-3 mb-3">
                                <div class="col-md-6">
                                    <label class="form-label" for="name">Full Name</label>
                                    <input type="text" class="form-control" id="name" name="name" 
                                           value="<%= user.getName() %>" required>
                                </div>

                                <div class="col-md-6">
                                    <label class="form-label" for="email">Email Address</label>
                                    <input type="email" class="form-control" id="email" name="email" 
                                           value="<%= user.getEmail() %>" required>
                                </div>

                                <div class="col-md-6">
                                    <label class="form-label" for="phone">Phone Number</label>
                                    <input type="tel" class="form-control" id="phone" name="phone" 
                                           value="<%= user.getPhone() %>" required>
                                </div>

                                <div class="col-md-6">
                                    <label class="form-label" for="username">Username (Fixed)</label>
                                    <input type="text" class="form-control text-muted" id="username" 
                                           value="<%= user.getUsername() %>" disabled>
                                </div>

                                <div class="col-md-6">
                                    <label class="form-label" for="vehicleNumber">Default Vehicle Plate</label>
                                    <input type="text" class="form-control" id="vehicleNumber" name="vehicleNumber" 
                                           value="<%= user.getVehicleNumber() %>" required>
                                </div>

                                <div class="col-md-6">
                                    <label class="form-label" for="vehicleType">Vehicle Class</label>
                                    <select class="form-select" id="vehicleType" name="vehicleType" required>
                                        <option value="Car" <%= "Car".equalsIgnoreCase(user.getVehicleType()) ? "selected" : "" %>>Car / Sedan / SUV</option>
                                        <option value="EV" <%= "EV".equalsIgnoreCase(user.getVehicleType()) ? "selected" : "" %>>Electric Vehicle (EV)</option>
                                        <option value="Bike" <%= "Bike".equalsIgnoreCase(user.getVehicleType()) ? "selected" : "" %>>Motorcycle / Two-Wheeler</option>
                                    </select>
                                </div>
                            </div>

                            <button type="submit" class="btn-smart-primary btn-sm px-4">
                                <i class="bi bi-floppy-fill me-1"></i> Save Profile Details
                            </button>
                        </form>
                    </div>
                </div>
            </div>

            <!-- Right: Change Password -->
            <div class="col-lg-5">
                <div class="double-bezel-card h-100">
                    <div class="double-bezel-inner">
                        <div class="d-flex align-items-center gap-2 mb-3">
                            <i class="bi bi-shield-lock-fill fs-4" style="color: var(--cyan-accent);"></i>
                            <h3 class="fs-5 text-white fw-bold mb-0">Update Password</h3>
                        </div>
                        <p class="text-secondary small mb-4">Ensure your account is protected with a secure password containing at least 6 characters.</p>

                        <form action="${pageContext.request.contextPath}/profile" method="post">
                            <input type="hidden" name="action" value="changePassword">
                            
                            <div class="mb-3">
                                <label class="form-label" for="currentPassword">Current Password</label>
                                <input type="password" class="form-control" id="currentPassword" name="currentPassword" required>
                            </div>

                            <div class="mb-3">
                                <label class="form-label" for="newPassword">New Password</label>
                                <input type="password" class="form-control" id="newPassword" name="newPassword" required minlength="6">
                            </div>

                            <div class="mb-4">
                                <label class="form-label" for="confirmPassword">Confirm New Password</label>
                                <input type="password" class="form-control" id="confirmPassword" name="confirmPassword" required minlength="6">
                            </div>

                            <button type="submit" class="btn-smart-outline btn-sm w-100 justify-content-center">
                                <i class="bi bi-key-fill me-1"></i> Update Security Password
                            </button>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
</main>

<jsp:include page="includes/footer.jsp"/>
