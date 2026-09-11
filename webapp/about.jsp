<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<jsp:include page="includes/header.jsp">
    <jsp:param name="title" value="About ParkMate - Smart Parking System"/>
</jsp:include>
<jsp:include page="includes/navbar.jsp"/>

<main class="py-5">
    <div class="container">
        <!-- Hero intro -->
        <div class="row align-items-center g-5 mb-5">
            <div class="col-lg-6">
                <span class="hero-tag">Smart City Mobility</span>
                <h1 class="fs-1 fw-bold mb-3">ParkMate – Urban Parking Reimagined</h1>
                <p class="text-secondary lead mb-4">
                    ParkMate bridges urban drivers with real-time parking stall telemetry, transforming congested city garages into efficient, predictable mobility hubs.
                </p>
                <div class="row g-3">
                    <div class="col-sm-6">
                        <div class="p-3 rounded" style="background: var(--bg-surface); border: 1px solid var(--border-subtle);">
                            <h3 class="fs-4 fw-bold text-white mb-1"><span style="color: var(--cyan-accent);">&lt;150ms</span></h3>
                            <p class="small text-secondary mb-0">Hardware Status Synchronisation</p>
                        </div>
                    </div>
                    <div class="col-sm-6">
                        <div class="p-3 rounded" style="background: var(--bg-surface); border: 1px solid var(--border-subtle);">
                            <h3 class="fs-4 fw-bold text-white mb-1"><span style="color: var(--status-available);">0%</span></h3>
                            <p class="small text-secondary mb-0">Double-Booking Conflict Rate</p>
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-lg-6">
                <div class="double-bezel-card">
                    <div class="double-bezel-inner p-0 overflow-hidden">
                        <img src="${pageContext.request.contextPath}/images/pages/about.jpg" 
                             alt="Smart Parking Ecosystem" class="img-fluid w-100" style="object-fit: cover; max-height: 380px;">
                    </div>
                </div>
            </div>
        </div>

        <!-- Technology Pillars -->
        <div class="py-4">
            <h2 class="fs-2 text-center mb-5">Core Technological Innovations</h2>
            <div class="row g-4">
                <div class="col-md-4">
                    <div class="glass-card h-100">
                        <div class="kpi-icon-box kpi-icon-available mb-3">
                            <i class="bi bi-broadcast-pin"></i>
                        </div>
                        <h4 class="fs-5 mb-2">Ground IoT Sensors</h4>
                        <p class="text-secondary small mb-0">
                            Wireless magnetic sensor pucks embedded in each stall surface detect vehicle metal mass and transmit availability statuses to our cloud gateway.
                        </p>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="glass-card h-100">
                        <div class="kpi-icon-box kpi-icon-occupied mb-3">
                            <i class="bi bi-database-fill-lock"></i>
                        </div>
                        <h4 class="fs-5 mb-2">ACID Transaction Locking</h4>
                        <p class="text-secondary small mb-0">
                            Pre-reservation database row locking guarantees that concurrent booking attempts for the same stall are executed in a serial, race-free manner.
                        </p>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="glass-card h-100">
                        <div class="kpi-icon-box kpi-icon-reserved mb-3">
                            <i class="bi bi-ev-station-fill"></i>
                        </div>
                        <h4 class="fs-5 mb-2">EV Infrastructure Ready</h4>
                        <p class="text-secondary small mb-0">
                            Dedicated charging bay monitoring pairs drivers with Level 2 and DC Fast Chargers, verifying both stall availability and charging plug readiness.
                        </p>
                    </div>
                </div>
            </div>
        </div>

        <!-- ParkMate Contact Banner -->
        <div class="row mt-2 mb-5">
            <div class="col-12">
                <div class="glass-card" style="background: linear-gradient(135deg, rgba(14,165,233,0.12), rgba(99,102,241,0.12)); border: 1px solid rgba(14,165,233,0.3);">
                    <div class="row align-items-center g-4">
                        <div class="col-md-6">
                            <div class="d-flex align-items-center gap-3 mb-3">
                                <div class="brand-icon-box" style="width:52px;height:52px;font-size:1.5rem;">
                                    <i class="bi bi-p-square-fill"></i>
                                </div>
                                <div>
                                    <div class="fs-4 fw-bold text-white">ParkMate</div>
                                    <div class="small text-secondary">Managed by <span class="text-info fw-semibold">Asvathan M</span></div>
                                </div>
                            </div>
                            <p class="text-secondary small mb-0">
                                ParkMate is a fully integrated smart parking management platform providing real-time slot monitoring, automated conflict prevention, and seamless driver reservations.
                            </p>
                        </div>
                        <div class="col-md-6">
                            <div class="d-flex flex-column gap-3">
                                <a href="tel:9150073691" class="d-flex align-items-center gap-3 p-3 rounded text-decoration-none" style="background: var(--bg-surface); border: 1px solid var(--border-subtle);">
                                    <div class="kpi-icon-box kpi-icon-available" style="width:40px;height:40px;font-size:1rem;">
                                        <i class="bi bi-telephone-fill"></i>
                                    </div>
                                    <div>
                                        <div class="text-white fw-semibold">Phone / WhatsApp</div>
                                        <div class="text-info small">9150073691</div>
                                    </div>
                                </a>
                                <a href="mailto:parkmate27@gmail.com" class="d-flex align-items-center gap-3 p-3 rounded text-decoration-none" style="background: var(--bg-surface); border: 1px solid var(--border-subtle);">
                                    <div class="kpi-icon-box kpi-icon-occupied" style="width:40px;height:40px;font-size:1rem;">
                                        <i class="bi bi-envelope-fill"></i>
                                    </div>
                                    <div>
                                        <div class="text-white fw-semibold">Email</div>
                                        <div class="text-info small">parkmate27@gmail.com</div>
                                    </div>
                                </a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</main>

<jsp:include page="includes/footer.jsp"/>
