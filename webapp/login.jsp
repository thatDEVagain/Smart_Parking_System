<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<jsp:include page="includes/header.jsp">
    <jsp:param name="title" value="Driver Login - Smart Parking System"/>
</jsp:include>
<jsp:include page="includes/navbar.jsp"/>

<main class="py-5">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-xl-9 col-lg-10">
                <div class="double-bezel-card">
                    <div class="double-bezel-inner p-0 overflow-hidden">
                        <div class="row g-0">
                            <!-- Left: Form -->
                            <div class="col-lg-6 p-4 p-md-5 d-flex flex-column justify-content-between">
                                <div>
                                    <div class="d-flex align-items-center gap-2 mb-4">
                                        <div class="brand-icon-box" style="width: 32px; height: 32px; font-size: 1rem;">
                                            <i class="bi bi-person-fill"></i>
                                        </div>
                                        <span class="fs-5 fw-bold text-white">Driver Portal</span>
                                    </div>
                                    <h2 class="fs-3 fw-bold mb-2">Welcome Back</h2>
                                    <p class="text-secondary small mb-4">Log in to manage your vehicle bookings, check bay telemetry, and view parking passes.</p>

                                    <jsp:include page="includes/alerts.jsp"/>

                                    <form action="${pageContext.request.contextPath}/login" method="post">
                                        <input type="hidden" name="roleType" value="USER">
                                        <div class="mb-3">
                                            <label class="form-label" for="identifier">Email or Username</label>
                                            <div class="input-group">
                                                <span class="input-group-text bg-dark border-secondary text-secondary"><i class="bi bi-envelope"></i></span>
                                                <input type="text" class="form-control" id="identifier" name="identifier" 
                                                       placeholder="e.g. john_doe or john@example.com" required autofocus>
                                            </div>
                                        </div>

                                        <div class="mb-4">
                                            <div class="d-flex justify-content-between align-items-center mb-1">
                                                <label class="form-label mb-0" for="password">Password</label>
                                            </div>
                                            <div class="input-group">
                                                <span class="input-group-text bg-dark border-secondary text-secondary"><i class="bi bi-lock"></i></span>
                                                <input type="password" class="form-control" id="password" name="password" 
                                                       placeholder="Enter your password" required>
                                            </div>
                                        </div>

                                        <button type="submit" class="btn-smart-primary w-100 justify-content-center py-2 mb-3">
                                            <span>Sign In to Driver Account</span>
                                            <i class="bi bi-arrow-right-short fs-5"></i>
                                        </button>
                                    </form>

                                    <div class="p-3 rounded mt-3" style="background: rgba(255, 255, 255, 0.03); border: 1px dashed var(--border-subtle);">
                                        <div class="small fw-bold text-white mb-1"><i class="bi bi-key-fill text-warning me-1"></i> Demo Test Credentials:</div>
                                        <div class="small text-secondary">Username: <code class="text-info">john_doe</code> | Password: <code class="text-info">User@123</code></div>
                                    </div>
                                </div>

                                <div class="pt-4 border-top mt-4 text-center small text-secondary" style="border-color: var(--border-subtle) !important;">
                                    Don't have an account yet? 
                                    <a href="${pageContext.request.contextPath}/register.jsp" class="fw-bold" style="color: var(--cyan-accent);">Register Here</a>
                                </div>
                            </div>

                            <!-- Right: Visual -->
                            <div class="col-lg-6 d-none d-lg-block position-relative">
                                <img src="${pageContext.request.contextPath}/images/auth/login.jpg" 
                                     alt="Secure Smart Authentication" class="w-100 h-100" style="object-fit: cover;">
                                <div class="position-absolute bottom-0 start-0 end-0 p-4" style="background: linear-gradient(transparent, rgba(6, 11, 20, 0.95));">
                                    <div class="badge-status badge-available mb-2">
                                        <span class="status-dot"></span> IoT Secured Pass
                                    </div>
                                    <h4 class="fs-5 text-white mb-1">Instant Ultrasonic Bay Verification</h4>
                                    <p class="text-secondary small mb-0">Hardware-level synchronisation locks your parking stall the moment your booking confirms.</p>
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
