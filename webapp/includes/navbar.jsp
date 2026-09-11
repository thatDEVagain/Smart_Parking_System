<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<nav class="navbar navbar-expand-lg smart-navbar">
    <div class="container">
        <a class="navbar-brand navbar-brand-logo" href="${pageContext.request.contextPath}/index.jsp">
            <div class="brand-icon-box">
                <i class="bi bi-p-square-fill"></i>
            </div>
            <span>Park<span style="color: var(--cyan-accent);">Mate</span></span>
        </a>

        <button class="navbar-toggler border-0" type="button" data-bs-toggle="collapse" data-bs-target="#smartNav">
            <i class="bi bi-list text-white fs-2"></i>
        </button>

        <div class="collapse navbar-collapse" id="smartNav">
            <ul class="navbar-nav me-auto mb-2 mb-lg-0 ms-lg-4">
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/index.jsp">Home</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/slots">Available Slots</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/about.jsp">About</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/contact.jsp">Contact</a>
                </li>
            </ul>

            <div class="d-flex align-items-center gap-3">
                <% if (session.getAttribute("user") != null) { 
                    com.smartparking.model.User currentUser = (com.smartparking.model.User) session.getAttribute("user");
                %>
                    <a href="${pageContext.request.contextPath}/user-dashboard.jsp" class="nav-link text-white">
                        <i class="bi bi-grid-1x2-fill me-1" style="color: var(--cyan-accent);"></i> Dashboard
                    </a>
                    <a href="${pageContext.request.contextPath}/reserve" class="btn-smart-primary btn-sm">
                        <i class="bi bi-plus-circle-fill"></i> Reserve Slot
                    </a>
                    <div class="dropdown">
                        <button class="btn-smart-outline btn-sm dropdown-toggle" type="button" data-bs-toggle="dropdown">
                            <i class="bi bi-person-circle me-1"></i> <%= currentUser.getName() %>
                        </button>
                        <ul class="dropdown-menu dropdown-menu-dark dropdown-menu-end" style="background: #0B132B; border: 1px solid var(--border-subtle);">
                            <li><a class="dropdown-item py-2" href="${pageContext.request.contextPath}/reservation/status"><i class="bi bi-clock-history me-2"></i>Active Reservation</a></li>
                            <li><a class="dropdown-item py-2" href="${pageContext.request.contextPath}/reservation/history"><i class="bi bi-journal-text me-2"></i>Booking History</a></li>
                            <li><a class="dropdown-item py-2" href="${pageContext.request.contextPath}/profile"><i class="bi bi-gear-fill me-2"></i>Profile Settings</a></li>
                            <li><hr class="dropdown-divider border-secondary"></li>
                            <li><a class="dropdown-item py-2 text-danger" href="${pageContext.request.contextPath}/logout"><i class="bi bi-box-arrow-right me-2"></i>Logout</a></li>
                        </ul>
                    </div>
                <% } else if (session.getAttribute("adminUser") != null) { 
                    com.smartparking.model.Admin currentAdmin = (com.smartparking.model.Admin) session.getAttribute("adminUser");
                %>
                    <a href="${pageContext.request.contextPath}/admin/dashboard" class="btn-smart-primary btn-sm">
                        <i class="bi bi-shield-lock-fill"></i> Admin Console
                    </a>
                    <a href="${pageContext.request.contextPath}/logout" class="btn-smart-outline btn-sm">
                        <i class="bi bi-box-arrow-right"></i> Logout
                    </a>
                <% } else { %>
                    <a href="${pageContext.request.contextPath}/login.jsp" class="btn-smart-outline btn-sm">
                        <i class="bi bi-box-arrow-in-right"></i> Login
                    </a>
                    <a href="${pageContext.request.contextPath}/register.jsp" class="btn-smart-primary btn-sm">
                        Register Free <span class="btn-pill-icon"><i class="bi bi-arrow-right-short"></i></span>
                    </a>
                    <a href="${pageContext.request.contextPath}/admin-login.jsp" class="btn btn-sm text-secondary" title="Administrator Login">
                        <i class="bi bi-shield-lock"></i>
                    </a>
                <% } %>
            </div>
        </div>
    </div>
</nav>
