<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="java.util.*, com.health.model.Vitals" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Doctor Home Page - Vitals</title>
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <style>
        body {
            font-family: Arial, sans-serif;
            padding: 20px;
            margin: 0;
        }

        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        h2 {
            margin: 0;
        }

        .top-bar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-top: 20px;
        }

        .section-title {
            font-size: 20px;
            font-weight: bold;
        }

        .top-buttons {
            display: flex;
            gap: 10px;
        }

        .top-buttons form {
            display: inline;
        }

        .top-buttons button {
            padding: 6px 12px;
            border: none;
            background-color: #e0e0e0;
            border-radius: 5px;
            cursor: pointer;
        }

        .top-buttons button:hover {
            background-color: #ccc;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 25px;
        }

        th, td {
            padding: 10px;
            border: 1px solid #aaa;
            text-align: center;
        }

        th {
            background-color: #f2f2f2;
        }

        .delete-btn {
            padding: 5px 10px;
            border: none;
            background-color: #e0e0e0;
            border-radius: 5px;
            cursor: pointer;
        }

        .delete-btn:hover {
            background-color: #d9534f;
            color: white;
        }

        #vitalsChart {
            margin-top: 30px;
        }
    </style>
</head>
<body>

<div class="header">
    <h2>Doctor Home Page</h2>
    <form action="logout" method="post">
        <button type="submit">Logout</button>
    </form>
</div>

<div class="top-bar">
    <div class="section-title"><span>Vitals</span></div>

    <div class="top-buttons">
        <form action="viewPatients">
            <button type="submit">Manage Patients</button>
        </form>
        <form action="exportVitals" method="get">
    <input type="hidden" name="patientId" value="<%= request.getParameter("patientId") %>">
    <button type="submit">Export</button>
</form>

        <form action="vitalForm" method="get">
            <input type="hidden" name="patientId" value="<%= request.getParameter("patientId") %>">
            <button type="submit">Record New Vital</button>
        </form>
        <form action="ViewVitalsAlertsServlet" method="get">
            <button type="submit">Vital Alerts</button>
        </form>
    </div>
</div>

<canvas id="vitalsChart" width="600" height="300"></canvas>

<%
    List<Vitals> vitals = (List<Vitals>) request.getAttribute("vitals");
%>

<script>
    const labels = [];
    const bpLowData = [];
    const bpHighData = [];
    const spo2Data = [];

    <% if (vitals != null) {
        for (Vitals v : vitals) { %>
            labels.push("<%= v.getRecordedOn() %>");
            bpLowData.push(<%= v.getBpLow() %>);
            bpHighData.push(<%= v.getBpHigh() %>);
            spo2Data.push(<%= v.getSpo2() %>);
    <%  }
    } %>

    const ctx = document.getElementById('vitalsChart').getContext('2d');
    new Chart(ctx, {
        type: 'line',
        data: {
            labels: labels,
            datasets: [
                {
                    label: 'BP Low',
                    data: bpLowData,
                    borderColor: 'blue',
                    fill: false
                },
                {
                    label: 'BP High',
                    data: bpHighData,
                    borderColor: 'green',
                    fill: false
                },
                {
                    label: 'SPO2',
                    data: spo2Data,
                    borderColor: 'red',
                    fill: false
                }
            ]
        },
        options: {
            responsive: true,
            plugins: {
                title: {
                    display: true,
                    text: "Patient's Vitals"
                }
            },
            scales: {
                y: {
                    title: {
                        display: true,
                        text: 'Vitals'
                    }
                },
                x: {
                    title: {
                        display: true,
                        text: 'Recorded On'
                    }
                }
            }
        }
    });
</script>

<table>
    <thead>
    <tr>
        <th>Sr. No</th>
        <th>Name</th>
        <th>Phone</th>
        <th>BP Low</th>
        <th>BP High</th>
        <th>SPO2</th>
        <th>Recorded On</th>
        <th>Action</th>
    </tr>
    </thead>
    <tbody>
    <%
        if (vitals != null && !vitals.isEmpty()) {
            int i = 1;
            for (Vitals v : vitals) {
    %>
    <tr>
        <td><%= i++ %></td>
        <td><%= v.getPatientName() %></td>
        <td><%= v.getPhone() %></td>
        <td><%= v.getBpLow() %></td>
        <td><%= v.getBpHigh() %></td>
        <td><%= v.getSpo2() %></td>
        <td><%= v.getRecordedOn() %></td>
        <td>
           <form action="DeleteVitalServlet" method="post" style="display:inline;">
    		<input type="hidden" name="vitalId" value="<%= v.getId() %>">
    		<input type="hidden" name="patientId" value="<%= request.getParameter("patientId") %>">
    		<button class="delete-btn" type="submit" onclick="return confirm('Are you sure you want to delete this vital?');">Delete</button>
			</form>

        </td>
    </tr>
    <%
            }
        } else {
    %>
    <tr><td colspan="8">No vitals found.</td></tr>
    <%
        }
    %>
    </tbody>
</table>

</body>
</html>
