<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // Invalidate session
    if (session != null) {
        session.invalidate();
    }

    // Prevent caching after logout
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate"); // HTTP 1.1
    response.setHeader("Pragma", "no-cache"); // HTTP 1.0
    response.setDateHeader("Expires", 0); // Proxies

    // Redirect to homepage / login page
    response.sendRedirect("index.html");
%>