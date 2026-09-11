<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String error = (String) request.getAttribute("error");
    if (error == null) error = (String) session.getAttribute("errorMessage");
    if (error == null && "unauthorized".equals(request.getParameter("error"))) {
        error = "Authentication required. Please log in to access that protected page.";
    }

    String success = (String) request.getAttribute("successMessage");
    if (success == null) success = (String) session.getAttribute("successMessage");
    if (success == null && "logged_out".equals(request.getParameter("msg"))) {
        success = "You have been logged out securely.";
    }

    // Clean up session messages after retrieval
    session.removeAttribute("errorMessage");
    session.removeAttribute("successMessage");
%>

<% if (error != null && !error.trim().isEmpty()) { %>
    <div class="smart-alert smart-alert-danger" role="alert">
        <i class="bi bi-exclamation-triangle-fill fs-5"></i>
        <div><%= error %></div>
    </div>
<% } %>

<% if (success != null && !success.trim().isEmpty()) { %>
    <div class="smart-alert smart-alert-success" role="alert">
        <i class="bi bi-check-circle-fill fs-5"></i>
        <div><%= success %></div>
    </div>
<% } %>

<div id="clientReserveError" class="smart-alert smart-alert-danger" style="display: none;" role="alert"></div>
