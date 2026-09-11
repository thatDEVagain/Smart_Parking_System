<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<footer class="smart-footer">
    <div class="container">
        <div class="row g-4 mb-4">
            <div class="col-lg-4 col-md-6">
                <div class="d-flex align-items-center gap-2 mb-3">
                    <div class="brand-icon-box" style="width: 36px; height: 36px; font-size: 1.1rem;">
                        <i class="bi bi-p-square-fill"></i>
                    </div>
                    <span class="fs-5 fw-bold text-white">ParkMate</span>
                </div>
                <p class="text-secondary small mb-3">
                    Next-generation intelligent parking infrastructure powered by wireless IoT sensors, instant availability tracking, and automated conflict-free bay reservations.
                </p>
                <div class="d-flex flex-column gap-1 mb-3">
                    <a href="tel:9150073691" class="small text-info text-decoration-none">
                        <i class="bi bi-telephone-fill me-1"></i>9150073691
                    </a>
                    <a href="mailto:parkmate27@gmail.com" class="small text-info text-decoration-none">
                        <i class="bi bi-envelope-fill me-1"></i>parkmate27@gmail.com
                    </a>
                </div>
                <div class="d-flex align-items-center gap-2">
                    <span class="status-dot" style="background: #10B981; box-shadow: 0 0 8px #10B981;"></span>
                    <span class="small text-muted">All 22 Bays Monitored & Live</span>
                </div>
            </div>

            <div class="col-lg-2 col-md-6 col-6">
                <h6 class="text-white mb-3 text-uppercase fs-6">Navigation</h6>
                <a href="${pageContext.request.contextPath}/index.jsp" class="footer-link">Home</a>
                <a href="${pageContext.request.contextPath}/slots" class="footer-link">Available Slots</a>
                <a href="${pageContext.request.contextPath}/about.jsp" class="footer-link">About System</a>
                <a href="${pageContext.request.contextPath}/contact.jsp" class="footer-link">Support & FAQs</a>
            </div>

            <div class="col-lg-3 col-md-6 col-6">
                <h6 class="text-white mb-3 text-uppercase fs-6">User Portals</h6>
                <a href="${pageContext.request.contextPath}/login.jsp" class="footer-link">Driver Login</a>
                <a href="${pageContext.request.contextPath}/register.jsp" class="footer-link">Create Account</a>
                <a href="${pageContext.request.contextPath}/reserve" class="footer-link">Reserve a Slot</a>
                <a href="${pageContext.request.contextPath}/admin-login.jsp" class="footer-link text-warning">Admin Console</a>
            </div>

            <div class="col-lg-3 col-md-6">
                <h6 class="text-white mb-3 text-uppercase fs-6">Security & Ops</h6>
                <p class="text-secondary small mb-2">
                    <i class="bi bi-shield-check text-cyan me-1" style="color: var(--cyan-accent);"></i> End-to-End Cryptographic Passwords
                </p>
                <p class="text-secondary small mb-2">
                    <i class="bi bi-cpu text-cyan me-1" style="color: var(--cyan-accent);"></i> Real-Time Database Concurrency Lock
                </p>
                <p class="text-secondary small mb-0">
                    <i class="bi bi-clock-history text-cyan me-1" style="color: var(--cyan-accent);"></i> 24/7 Automated Bay Telemetry
                </p>
            </div>
        </div>

        <div class="border-top pt-3 d-flex flex-column flex-md-row align-items-center justify-content-between text-muted small" style="border-color: var(--border-subtle) !important;">
            <div>&copy; <%= java.time.Year.now().getValue() %> ParkMate. All rights reserved.</div>
            <div class="d-flex gap-3 mt-2 mt-md-0">
                <span>MySQL + Jakarta Servlet + JSP + Apache Tomcat</span>
            </div>
        </div>
    </div>
</footer>

<!-- Bootstrap 5 JS Bundle -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<!-- Application Script -->
<script src="${pageContext.request.contextPath}/js/app.js"></script>
</body>
</html>
