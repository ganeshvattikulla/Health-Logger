<%@ page session="true" %>
<%
    if (session.getAttribute("doctor") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Dashboard - Health Logger</title>
</head>
<body>
    <h2>Welcome Doctor!</h2>
    <nav>
        <a href="addPatientForm.jsp">Add Patient</a> |
        <a href="viewPatients">View All Patients</a> |
        <a href="criticalVitals">Critical Patients</a> |
        <a href="logout">Logout</a>
    </nav>
</body>
</html>
