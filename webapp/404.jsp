<%@ page contentType="text/html;charset=UTF-8" language="java" isErrorPage="true" %>
<jsp:include page="includes/header.jsp">
    <jsp:param name="title" value="404 - Parking Stall Not Found"/>
</jsp:include>
<jsp:include page="includes/navbar.jsp"/>

<main class="py-5 text-center">
    <div class="container py-5">
        <div class="max-w-700 mx-auto">
            <div class="display-1 fw-bold font-monospace mb-2" style="color: var(--cyan-accent);">404</div>
            <h1 class="fs-2 text-white fw-bold mb-3">Parking Destination Not Found</h1>
            <p class="text-secondary lead mb-4">
                The parking resource, pass code, or endpoint you navigated to does not exist or has been relocated.
            </p>
            <div class="d-flex justify-content-center gap-3">
                <a href="${pageContext.request.contextPath}/index.jsp" class="btn-smart-primary">
                    <i class="bi bi-house-door-fill me-1"></i> Return to Homepage
                </a>
                <a href="${pageContext.request.contextPath}/slots" class="btn-smart-outline">
                    <i class="bi bi-grid-3x3-gap-fill me-1"></i> Browse Available Bays
                </a>
            </div>
        </div>
    </div>
</main>

<jsp:include page="includes/footer.jsp"/>
