<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<jsp:include page="includes/header.jsp">
    <jsp:param name="title" value="Driver Registration - Smart Parking System"/>
</jsp:include>
<jsp:include page="includes/navbar.jsp"/>

<main class="py-5">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-xl-10 col-lg-11">
                <div class="double-bezel-card">
                    <div class="double-bezel-inner p-0 overflow-hidden">
                        <div class="row g-0">
                            <!-- Left: Form -->
                            <div class="col-lg-7 p-4 p-md-5">
                                <div class="d-flex align-items-center gap-2 mb-3">
                                    <div class="brand-icon-box" style="width: 32px; height: 32px; font-size: 1rem;">
                                        <i class="bi bi-person-plus-fill"></i>
                                    </div>
                                    <span class="fs-5 fw-bold text-white">Driver Registration</span>
                                </div>
                                <h2 class="fs-3 fw-bold mb-2">Create Your Smart Parking Pass</h2>
                                <p class="text-secondary small mb-4">Register your personal and vehicle credentials for automated bay matching and instant reservation confirmation.</p>

                                <jsp:include page="includes/alerts.jsp"/>

                                <form action="${pageContext.request.contextPath}/register" method="post" id="registerForm">
                                    <div class="row g-3">
                                        <div class="col-md-6">
                                            <label class="form-label" for="name">Full Name</label>
                                            <input type="text" class="form-control" id="name" name="name" 
                                                   value="${formName != null ? formName : ''}" placeholder="e.g. John Doe" required>
                                        </div>

                                        <div class="col-md-6">
                                            <label class="form-label" for="email">Email Address</label>
                                            <input type="email" class="form-control" id="email" name="email" 
                                                   value="${formEmail != null ? formEmail : ''}" placeholder="john@example.com" required>
                                        </div>

                                        <div class="col-md-6">
                                            <label class="form-label" for="phone">Phone Number</label>
                                            <input type="tel" class="form-control" id="phone" name="phone" 
                                                   value="${formPhone != null ? formPhone : ''}" placeholder="+1-555-0100" required>
                                        </div>

                                        <div class="col-md-6">
                                            <label class="form-label" for="username">Username</label>
                                            <input type="text" class="form-control" id="username" name="username" 
                                                   value="${formUsername != null ? formUsername : ''}" placeholder="john_doe" required>
                                        </div>

                                        <div class="col-md-6">
                                            <label class="form-label" for="vehicleNumber">Vehicle Plate Number</label>
                                            <input type="text" class="form-control" id="vehicleNumber" name="vehicleNumber" 
                                                   value="${formVehicleNumber != null ? formVehicleNumber : ''}" placeholder="e.g. ABC-1234" required>
                                        </div>

                                        <div class="col-md-6">
                                            <label class="form-label" for="vehicleType">Vehicle Type</label>
                                            <select class="form-select" id="vehicleType" name="vehicleType" required>
                                                <option value="Car" ${formVehicleType == 'Car' ? 'selected' : ''}>Car / Sedan / SUV</option>
                                                <option value="EV" ${formVehicleType == 'EV' ? 'selected' : ''}>Electric Vehicle (EV)</option>
                                                <option value="Bike" ${formVehicleType == 'Bike' ? 'selected' : ''}>Motorcycle / Bike</option>
                                            </select>
                                        </div>

                                        <div class="col-md-6">
                                            <label class="form-label" for="password">Password (Min. 6 chars)</label>
                                            <input type="password" class="form-control" id="password" name="password" 
                                                   placeholder="••••••••" required minlength="6">
                                        </div>

                                        <div class="col-md-6">
                                            <label class="form-label" for="confirmPassword">Confirm Password</label>
                                            <input type="password" class="form-control" id="confirmPassword" name="confirmPassword" 
                                                   placeholder="••••••••" required minlength="6">
                                        </div>
                                    </div>

                                    <div class="mt-4">
                                        <button type="submit" class="btn-smart-primary w-100 justify-content-center py-2 mb-3">
                                            <span>Create Driver Account</span>
                                            <i class="bi bi-arrow-right-short fs-5"></i>
                                        </button>
                                    </div>
                                </form>

                                <div class="pt-3 border-top mt-3 text-center small text-secondary" style="border-color: var(--border-subtle) !important;">
                                    Already registered? 
                                    <a href="${pageContext.request.contextPath}/login.jsp" class="fw-bold" style="color: var(--cyan-accent);">Sign In Here</a>
                                </div>
                            </div>

                            <!-- Right: Visual -->
                            <div class="col-lg-5 d-none d-lg-block position-relative">
                                <img src="${pageContext.request.contextPath}/images/auth/register.jpg" 
                                     alt="Driver Registration" class="w-100 h-100" style="object-fit: cover;">
                                <div class="position-absolute bottom-0 start-0 end-0 p-4" style="background: linear-gradient(transparent, rgba(6, 11, 20, 0.95));">
                                    <h4 class="fs-5 text-white mb-1">Pre-Checkin & Fast Pass</h4>
                                    <p class="text-secondary small mb-0">Save vehicle profiles to book in one tap and receive barrier pass codes directly to your dashboard.</p>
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
