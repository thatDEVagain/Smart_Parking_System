<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<jsp:include page="includes/header.jsp">
    <jsp:param name="title" value="Administrator Portal - Smart Parking"/>
</jsp:include>
<jsp:include page="includes/navbar.jsp"/>

<main class="py-5">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-xl-8 col-lg-9">
                <div class="double-bezel-card" style="border-color: rgba(245, 158, 11, 0.3);">
                    <div class="double-bezel-inner p-0 overflow-hidden">
                        <div class="row g-0">
                            <!-- Left: Form -->
                            <div class="col-lg-6 p-4 p-md-5 d-flex flex-column justify-content-between">
                                <div>
                                    <div class="d-flex align-items-center gap-2 mb-3">
                                        <div class="brand-icon-box" style="width: 34px; height: 34px; font-size: 1rem; background: linear-gradient(135deg, #EF4444, #F59E0B);">
                                            <i class="bi bi-shield-shaded text-white"></i>
                                        </div>
                                        <span class="fs-5 fw-bold text-white">Admin Console</span>
                                    </div>
                                    <h2 class="fs-3 fw-bold mb-2 text-warning">System Operations</h2>
                                    <p class="text-secondary small mb-4">Privileged authentication for facility operators, bay maintenance controllers, and parking supervisors.</p>

                                    <jsp:include page="includes/alerts.jsp"/>

                                    <form action="${pageContext.request.contextPath}/login" method="post">
                                        <input type="hidden" name="roleType" value="ADMIN">
                                        <div class="mb-3">
                                            <label class="form-label" for="identifier">Operator Username / Email</label>
                                            <div class="input-group">
                                                <span class="input-group-text bg-dark border-secondary text-secondary"><i class="bi bi-person-badge"></i></span>
                                                <input type="text" class="form-control" id="identifier" name="identifier" 
                                                       placeholder="e.g. admin or admin@smartparking.com" required autofocus>
                                            </div>
                                        </div>

                                        <div class="mb-4">
                                            <label class="form-label" for="password">Security Password</label>
                                            <div class="input-group">
                                                <span class="input-group-text bg-dark border-secondary text-secondary"><i class="bi bi-key"></i></span>
                                                <input type="password" class="form-control" id="password" name="password" 
                                                       placeholder="Enter master password" required>
                                            </div>
                                        </div>

                                        <button type="submit" class="btn btn-warning w-100 fw-bold py-2 mb-3 rounded-pill shadow">
                                            <i class="bi bi-shield-lock-fill me-1"></i> Authorize Admin Access
                                        </button>
                                    </form>

                                    <div class="p-3 rounded mt-3" style="background: rgba(245, 158, 11, 0.08); border: 1px dashed rgba(245, 158, 11, 0.3);">
                                        <div class="small fw-bold text-warning mb-1"><i class="bi bi-person-badge-fill me-1"></i>Admin Login:</div>
                                        <div class="small text-secondary">Username: <code class="text-warning">Asvathan</code> | Password: <code class="text-warning">asvathan27</code></div>
                                    </div>
                                </div>

                                <div class="pt-3 border-top mt-4 text-center small text-secondary" style="border-color: var(--border-subtle) !important;">
                                    Standard driver? 
                                    <a href="${pageContext.request.contextPath}/login.jsp" class="fw-bold" style="color: var(--cyan-accent);">Go to Driver Login</a>
                                </div>
                            </div>

                            <!-- Right: Visual -->
                            <div class="col-lg-6 d-none d-lg-block position-relative">
                                <img src="${pageContext.request.contextPath}/images/dashboard/admin-dashboard.jpg" 
                                     alt="Admin Operations Console" class="w-100 h-100" style="object-fit: cover;">
                                <div class="position-absolute bottom-0 start-0 end-0 p-4" style="background: linear-gradient(transparent, rgba(6, 11, 20, 0.95));">
                                    <div class="badge bg-warning text-dark fw-bold mb-2">Central Node</div>
                                    <h4 class="fs-5 text-white mb-1">Multi-Bay Facility Command</h4>
                                    <p class="text-secondary small mb-0">Monitor 100% of bays, enforce maintenance overrides, review occupancy analytics, and manage bookings.</p>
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
