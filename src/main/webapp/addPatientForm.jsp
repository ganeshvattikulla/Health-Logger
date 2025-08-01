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
    <title>Add Patient</title>
</head>
<body>
    <h2>Add Patient</h2>
    <form action="addPatient" method="post">
        <label>Name:</label> <input type="text" name="name" required><br><br>
        <label>Email:</label> <input type="email" name="email" required><br><br>
        <label>Phone:</label> <input type="text" name="phone" required><br><br>
        <label>Age:</label> <input type="number" name="age" required><br><br>
        <label>Gender:</label> 
        <select name="gender">
            <option>Male</option>
            <option>Female</option>
        </select><br><br>
        <label>Diagnosis:</label> <input type="text" name="diagnosis" required><br><br>
        <label>Remarks:</label> <input type="text" name="remarks"><br><br>
        <input type="submit" value="Add Patient">
    </form>
    <br>
    <a href="dashboard.jsp">Back to Dashboard</a>
</body>
</html>
