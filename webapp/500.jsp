<%@ page contentType="text/html;charset=UTF-8" language="java" isErrorPage="true" %>
<jsp:include page="includes/header.jsp">
    <jsp:param name="title" value="500 - Server Error"/>
</jsp:include>
<jsp:include page="includes/navbar.jsp"/>

<main class="py-5 text-center">
    <div class="container py-5">
        <div class="max-w-700 mx-auto">
            <div class="display-1 fw-bold font-monospace mb-2 text-danger">500</div>
            <h1 class="fs-2 text-white fw-bold mb-3">Facility Hub System Error</h1>
            <p class="text-secondary lead mb-4">
                An unexpected server anomaly occurred while communicating with the parking database. Our operations team has been notified.
            </p>
            <div class="d-flex justify-content-center gap-3">
                <a href="${pageContext.request.contextPath}/index.jsp" class="btn-smart-primary">
                    <i class="bi bi-house-door-fill me-1"></i> Return to Homepage
                </a>
                <a href="${pageContext.request.contextPath}/contact.jsp" class="btn-smart-outline">
                    <i class="bi bi-headset me-1"></i> Contact Facility Support
                </a>
            </div>
        </div>
    </div>
</main>

<jsp:include page="includes/footer.jsp"/>
