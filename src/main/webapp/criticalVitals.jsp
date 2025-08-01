<%@ page import="java.util.*, com.health.model.Patient" %>
<%@ page session="true" %>

<%
    if (session.getAttribute("doctor") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    List<Patient> criticalPatients = (List<Patient>) request.getAttribute("criticalPatients");
%>

<html>
<head>
    <title>Critical Patients</title>
</head>
<body>
    <h2>Critical Patients (BP High ≥ 160 or SPO2 ≤ 90)</h2>
    <a href="dashboard.jsp">Back to Dashboard</a><br><br>

    <table border="1">
        <tr>
            <th>ID</th><th>Name</th><th>Diagnosis</th><th>Phone</th><th>Actions</th>
        </tr>
        <%
            if (criticalPatients != null && !criticalPatients.isEmpty()) {
                for (Patient p : criticalPatients) {
        %>
        <tr>
            <td><%= p.getId() %></td>
            <td><%= p.getName() %></td>
            <td><%= p.getDiagnosis() %></td>
            <td><%= p.getPhone() %></td>
            <td>
                <a href="viewVitals?patientId=<%= p.getId() %>">View Vitals</a>
            </td>
        </tr>
        <%
                }
            } else {
        %>
        <tr><td colspan="5">No critical patients found.</td></tr>
        <%
            }
        %>
    </table>
</body>
</html>
