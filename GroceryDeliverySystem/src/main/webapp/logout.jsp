<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="javax.servlet.http.HttpSession" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Logout</title>
</head>

<body>

<%
    // Get existing session (do not create new one)
    HttpSession sessionObj = request.getSession(false);

    // Invalidate session if it exists
    if (sessionObj != null) {
        sessionObj.invalidate();
    }

    // Redirect to login page
    response.sendRedirect("index.jsp");
%>

</body>
</html>