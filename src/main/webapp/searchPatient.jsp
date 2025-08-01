<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="java.util.*, com.health.model.Patient" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Doctor Home Page - Search Patient</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            padding: 30px;
           
        }

        .container {
            max-width: auto;
            margin: auto;
        }

        h2 {
            text-align: left;
            margin-bottom: 20px;
        }

        .top-buttons {
            display: flex;
            align-items: center;
            gap: 10px;
            margin-bottom: 20px;
        }

        .top-buttons form {
            margin: 0;
        }

        .top-buttons h3 {
            margin-left: auto;
            font-size: 18px;
            font-weight: normal;
        }

        .search-bar {
            margin-bottom: 30px;
            text-align: left;
        }

        .search-bar input[type="text"] {
            padding: 8px;
            width: 300px;
            font-size: 14px;
            border: 1px solid #ccc;
            border-radius: 5px;
        }

        .search-bar button {
            padding: 8px 16px;
            font-size: 14px;
            border: none;
            background-color: #e0e0e0;
            border-radius: 5px;
            cursor: pointer;
        }

        .search-bar button:hover,
        .top-buttons button:hover,
        td button:hover {
            background-color: #d5d5d5;
        }

        button {
            padding: 8px 14px;
            font-size: 14px;
            border: none;
            background-color: #e0e0e0;
            border-radius: 5px;
            cursor: pointer;
            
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

        .actions form {
            display: inline;
        }
    </style>
</head>
<body>

<div class="container">
    <h2>Doctor Home Page</h2>

    <div class="top-buttons">
        <form action="viewPatients">
            <button type="submit">Home</button>
        </form>
        <form action="patientForm.jsp" method="get">
            <button type="submit">Add Patient</button>
        </form>
        
    </div>
<h3>Search Patient</h3>
    <div class="search-bar">
        <form action="searchPatient" method="get">
            <input type="text" name="query" placeholder="Search Patient" required>
            <button type="submit">Search</button>
        </form>
    </div>

    <%
        List<Patient> patientList = (List<Patient>) request.getAttribute("patients");
        if (patientList != null && !patientList.isEmpty()) {
    %>
    <p>Patient(<%= patientList.size() %>):</p>
    <table>
        <thead>
        <tr>
            <th>Sl No</th>
            <th>Patient ID</th>
            <th>Name / Age</th>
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
            <td><%= count++ %></td>
            <td><%= p.getId() %></td>
            <td><%= p.getName() %> / <%= p.getAge() %></td>
            <td><%= p.getEmail() %></td>
            <td><%= p.getPhone() %></td>
            <td><%= p.getDiagnosis() %></td>
            <td><%= p.getRemarks() %></td>
            <td><%= p.getGender() %></td>
            <td>
                <form action="ManageVitals.jsp" method="get" style="display:inline;">
                    <input type="hidden" name="patientId" value="<%= p.getId() %>">
                    <button type="submit">Manage Vitals</button>
                </form>
                <form action="UpdatePatient.jsp" method="get" style="display:inline;">
                    <input type="hidden" name="patientId" value="<%= p.getId() %>">
                    <button type="submit">Update</button>
                </form>
                <form action="DeletePatientServlet" method="post" style="display:inline;">
                    <input type="hidden" name="patientId" value="<%= p.getId() %>">
                    <button type="submit" onclick="return confirm('Are you sure you want to delete this patient?');">Delete</button>
                </form>
            </td>
        </tr>
        <%
            }
        %>
        </tbody>
    </table>
    <%
        } else if (patientList != null) {
    %>
    <p style="text-align:center;">No matching patient found.</p>
    <%
        }
    %>
</div>
</body>
</html>