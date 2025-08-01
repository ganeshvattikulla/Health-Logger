<%@ page session="true" %>
<%@ page import="java.util.*, com.health.model.Patient" %>

<%
    if (session.getAttribute("doctor") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    List<Patient> patients = (List<Patient>) request.getAttribute("patients");
%>

<html>
<head>
    <title>All Patients</title>
    <style>
        table, th, td {
            border: 1px solid black;
            border-collapse: collapse;
            padding: 8px;
        }
    </style>
</head>
<body>
    <h2>Patient List</h2>
    <a href="dashboard.jsp">Back to Dashboard</a><br><br>

    <form action="searchPatient" method="get">
        <input type="text" name="query" placeholder="Search by name..." required>
        <input type="submit" value="Search">
    </form><br>

   <table>
    <tr>
        <th>ID</th>
        <th>Name - Age</th>
        <th>Email</th>
        <th>Phone</th>
        <th>Diagnosis</th>
        <th>Remarks</th>
        <th>Gender</th>
        <th>Actions</th>
    </tr>
    <%
        if (patients != null) {
            for (Patient p : patients) {
    %>
    <tr>
        <td><%= p.getId() %></td>
        <td><%= p.getName() %> - <%= p.getAge() %></td>
        <td><%= p.getEmail() %></td>
        <td><%= p.getPhone() %></td>
        <td><%= p.getDiagnosis() %></td>
        <td><%= p.getRemarks() %></td>
        <td><%= p.getGender() %></td>
        <td>
            <a href="addVitalsForm.jsp?patientId=<%= p.getId() %>">Add Vitals</a> |
            <a href="viewVitals?patientId=<%= p.getId() %>">View Vitals</a>
        </td>
    </tr>
    <%
            }
        }
    %>
</table>

</body>
</html>
