<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.health.model.Vitals" %>

<html>
<head>
    <title>Vitals Alerts</title>
    <style>
        body {
            font-family: Arial;
            background-color: #f8f9fa;
            margin: 20px;
        }

        h2 {
            color: red;
        }

        .top-bar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin: 20px 0;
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
            background: white;
        }

        th, td {
            padding: 10px;
            border: 1px solid #dee2e6;
            text-align: center;
        }

        tr:nth-child(even) {
            background-color: #f2f2f2;
        }

        .button {
            padding: 8px 12px;
            background-color: #007bff;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }

        .button:hover {
            background-color: #0056b3;
        }

        .delete-btn:hover {
            background-color: darkred;
        }

        .alert {
            color: red;
            font-weight: bold;
        }
    </style>
</head>
<body>

    <h2>Vital Alerts</h2>

    <!-- TOP BAR START -->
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

            
        </div>
    </div>
    <!-- TOP BAR END -->

    <table>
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

        <%
            List<Vitals> alertVitals = (List<Vitals>) request.getAttribute("alertVitals");
            int sr = 1;
            if (alertVitals != null && !alertVitals.isEmpty()) {
                for (Vitals v : alertVitals) {
                    int bpLow = v.getBpLow();
                    int bpHigh = v.getBpHigh();
                    int spo2 = v.getSpo2();
        %>
        <tr>
            <td><%= sr++ %></td>
            <td><%= v.getPatientName() %></td>
            <td><%= v.getPhone() %></td>
            <td class="<%= (bpLow < 60) ? "alert" : "" %>"><%= bpLow %></td>
            <td class="<%= (bpHigh > 140) ? "alert" : "" %>"><%= bpHigh %></td>
            <td class="<%= (spo2 < 90) ? "alert" : "" %>"><%= spo2 %></td>
            <td><%= v.getRecordedOn() %></td>
            <td>
                <form action="DeleteVitalServlet" method="post">
                    <input type="hidden" name="vitalId" value="<%= v.getId() %>">
                    <input type="hidden" name="patientId" value="<%= v.getPatientId() %>">
                    <input type="submit" value="Delete" class="button delete-btn">
                </form>
            </td>
        </tr>
        <%
                }
            } else {
        %>
        <tr>
            <td colspan="8">No vital alerts found.</td>
        </tr>
        <%
            }
        %>
    </table>

</body>
</html>
