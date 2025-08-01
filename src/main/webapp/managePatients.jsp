<%@ page session="true" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8" import="java.util.*, com.health.model.Patient"%>
<%
if (session.getAttribute("doctor") == null) {
	response.sendRedirect("login.jsp");
	return;
}
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Manage Patients</title>
<style>
    body {
        font-family: Arial, sans-serif;
        padding: 30px;
    }

    .container {
        max-width: auto;
        margin: auto;
    }

    h1 {
        text-align: left;
        margin-bottom: 20px;
    }

    .button-bar {
        display: flex;
        align-items: center;
        gap: 10px;
        margin-bottom: 20px;
    }

    .button-bar form {
        margin: 0;
    }

    button {
        padding: 8px 14px;
        font-size: 14px;
        border: none;
        background-color: #e0e0e0;
        border-radius: 5px;
        cursor: pointer;
    }

    button:hover {
        background-color: #d5d5d5;
    }

    table {
        width: 100%;
        border-collapse: collapse;
        margin-top: 10px;
    }

    th, td {
        padding: 10px;
        border: 1px solid #aaa;
        text-align: center;
    }

    th {
        background-color: #f0f0f0;
    }

    td button {
        margin-right: 5px;
        background-color: #f2f2f2;
        border: 1px solid #ccc;
    }

    .action-btn form {
        display: inline;
    }

    .count {
        margin-bottom: 10px;
    }
</style>

</head>
<body>
<div class="container">
	<%
String msg = (String) session.getAttribute("msg");
if (msg != null) {
%>
    <script>
        alert("<%= msg.replace("\"", "\\\"").replace("\n", "\\n") %>");
    </script>
<%
    session.removeAttribute("msg");
}
%>

	<h1>Doctor Home Page</h1>
	 
<%
	// Retrieve the list of patients from request attribute.
	List<Patient> patientList = (List<Patient>) request.getAttribute("patients");
	if (patientList == null || patientList.isEmpty()) {
		out.println("<p>No patients found.</p>");
	} else {
	%>
	<div class="button-bar">
	<p class="count">Patients [ <%= patientList.size() %> ]</p>
    <form action="searchPatient.jsp">
        <button type="submit">Search Patient</button>
    </form>
    <form action="patientForm.jsp" method="get">
        <button type="submit">Add Patient</button>
    </form>
    <form action="manageVitals">
        <button type="submit">Manage Vitals</button>
    </form>
</div>


	
	
	
	<table>
		<thead>
			<tr>
				<th>Sl No</th>
				
				<th>Name - Age</th>
				<th>Email</th>
				<th>Phone</th>
				<th>Diagnosis</th>
				<th>Remarks</th>
				<th>Gender</th>
				<th>Actions</th>
			</tr>
		</thead>
		<tbody>
			<%
			int count = 1;
			for (Patient p : patientList) {
			%>
			<tr>
				<td><%=count++%></td>
				
				<td><%=p.getName()%> - <%=p.getAge()%></td>
				<td><%=p.getEmail()%></td>
				<td><%=p.getPhone()%></td>
				<td><%=p.getDiagnosis()%></td>
				<td><%=p.getRemarks()%></td>
				<td><%=p.getGender()%></td>
				<td>
					<form action="vitalForm" method="get"
						style="display: inline;">
						<input type="hidden" name="patientId" value="<%=p.getId()%>">
						<button class="action-btn" type="submit">Manage Vitals</button>
					</form>
					<form action="updatePatientForm" method="get"
						style="display: inline;">
						<input type="hidden" name="patientId" value="<%=p.getId()%>">
						<button class="action-btn" type="submit">Update</button>
					</form>
					<form action="DeletePatientServlet" method="post"
						style="display: inline;">
						<input type="hidden" name="patientId" value="<%=p.getId()%>">
						<button class="action-btn" type="submit"
							onclick="return confirm('Are you sure you want to delete this patient?');">Delete</button>
					</form>
				</td>
			</tr>
			<%
			}
			%>
		</tbody>
	</table>
	<%
	}
	%>
	</div>
</body>
</html>
