<%@ page import="java.util.*, com.health.model.Vitals" %>
<%@ page session="true" %>
<%
    if (session.getAttribute("doctor") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    List<Vitals> vitals = (List<Vitals>) request.getAttribute("vitals");
    int patientId = Integer.parseInt(request.getParameter("patientId"));
%>
<!DOCTYPE html>
<html>
<head>
    <title>Vitals for Patient</title>
</head>
<body>
    <h2>Vitals for Patient ID: <%= patientId %></h2>
    <table border="1">
        <tr>
            <th>ID</th>
            <th>BP High</th>
            <th>BP Low</th>
            <th>SPO2</th>
            <th>Recorded On</th>
        </tr>
        <%
            if (vitals != null) {
                for (Vitals v : vitals) {
        %>
        <tr>
            <td><%= v.getId() %></td>
            <td><%= v.getBpHigh() %></td>
            <td><%= v.getBpLow() %></td>
            <td><%= v.getSpo2() %></td>
            <td><%= v.getRecordedOn() %></td>
        </tr>
        <%
                }
            }
        %>
    </table>
    <br>
    <a href="viewPatients">Back to Patient List</a>
</body>
</html>
