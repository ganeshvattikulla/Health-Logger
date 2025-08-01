<%@ page session="true" %>
<%
    if (session.getAttribute("doctor") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    String patientId = request.getParameter("patientId");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Add Vitals</title>
</head>
<body>
    <h2>Add Vitals for Patient ID: <%= patientId %></h2>
    <form action="addVitals" method="post">
    <input type="hidden" name="patientId" value="<%= patientId %>">
    <label>BP High:</label> <input type="number" name="bp_high" required><br><br>
    <label>BP Low:</label> <input type="number" name="bp_low" required><br><br>
    <label>SPO2:</label> <input type="number" name="spo2" required><br><br>
    <input type="submit" value="Add Vitals">
</form>

    <br>
    <a href="viewPatients">Back to Patient List</a>
</body>
</html>
