<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<jsp:include page="includes/header.jsp">
    <jsp:param name="title" value="Contact Support - ParkMate"/>
</jsp:include>
<jsp:include page="includes/navbar.jsp"/>

<main class="py-5">
    <div class="container">
        <div class="row g-5">
            <div class="col-lg-6">
                <span class="hero-tag">Helpdesk & Support</span>
                <h1 class="fs-1 fw-bold mb-3">24/7 Facility Assistance</h1>
                <p class="text-secondary mb-4">
                    Need help finding your parking stall, resolving a gate barrier issue, or updating your vehicle profile? Our automated operations team is available around the clock.
                </p>

                <div class="d-flex flex-column gap-3 mb-4">
                    <div class="d-flex align-items-center gap-3 p-3 rounded" style="background: var(--bg-surface); border: 1px solid var(--border-subtle);">
                        <div class="kpi-icon-box kpi-icon-total" style="width: 44px; height: 44px; font-size: 1.2rem;">
                            <i class="bi bi-geo-alt-fill"></i>
                        </div>
                        <div>
                            <div class="text-white fw-bold">Facility Location</div>
                            <div class="small text-secondary">ParkMate Smart Garage, Metro City Hub</div>
                        </div>
                    </div>

                    <div class="d-flex align-items-center gap-3 p-3 rounded" style="background: var(--bg-surface); border: 1px solid var(--border-subtle);">
                        <div class="kpi-icon-box kpi-icon-available" style="width: 44px; height: 44px; font-size: 1.2rem;">
                            <i class="bi bi-telephone-fill"></i>
                        </div>
                        <div>
                            <div class="text-white fw-bold">ParkMate Helpline</div>
                            <div class="small text-secondary"><a href="tel:9150073691" class="text-info text-decoration-none">9150073691</a> &nbsp;(24/7 Support)</div>
                        </div>
                    </div>

                    <div class="d-flex align-items-center gap-3 p-3 rounded" style="background: var(--bg-surface); border: 1px solid var(--border-subtle);">
                        <div class="kpi-icon-box kpi-icon-occupied" style="width: 44px; height: 44px; font-size: 1.2rem;">
                            <i class="bi bi-envelope-fill"></i>
                        </div>
                        <div>
                            <div class="text-white fw-bold">Email Support</div>
                            <div class="small text-secondary"><a href="mailto:parkmate27@gmail.com" class="text-info text-decoration-none">parkmate27@gmail.com</a></div>
                        </div>
                    </div>
                </div>
            </div>

            <div class="col-lg-6">
                <div class="double-bezel-card">
                    <div class="double-bezel-inner">
                        <h3 class="fs-4 fw-bold mb-3">Send Us a Direct Message</h3>
                        <form onsubmit="event.preventDefault(); document.getElementById('contactSuccess').style.display='block'; this.reset();">
                            <div class="mb-3">
                                <label class="form-label" for="contactName">Your Name</label>
                                <input type="text" class="form-control" id="contactName" required placeholder="John Doe">
                            </div>
                            <div class="mb-3">
                                <label class="form-label" for="contactEmail">Email Address</label>
                                <input type="email" class="form-control" id="contactEmail" required placeholder="john@example.com">
                            </div>
                            <div class="mb-3">
                                <label class="form-label" for="contactCategory">Issue Category</label>
                                <select class="form-select" id="contactCategory">
                                    <option value="reservation">Reservation Assistance</option>
                                    <option value="barrier">Gate Barrier / Scanner Issue</option>
                                    <option value="ev">EV Charger Malfunction</option>
                                    <option value="billing">Account Inquiry</option>
                                </select>
                            </div>
                            <div class="mb-4">
                                <label class="form-label" for="contactMessage">Message</label>
                                <textarea class="form-control" id="contactMessage" rows="4" required placeholder="Describe your query or feedback..."></textarea>
                            </div>
                            <div id="contactSuccess" class="smart-alert smart-alert-success mb-3" style="display: none;">
                                <i class="bi bi-check-circle-fill"></i>
                                <div>Thank you! Your inquiry has been routed to the facility duty officer.</div>
                            </div>
                            <button type="submit" class="btn-smart-primary w-100 justify-content-center py-2">
                                Send Message <i class="bi bi-send-fill ms-1"></i>
                            </button>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
</main>

<jsp:include page="includes/footer.jsp"/>
