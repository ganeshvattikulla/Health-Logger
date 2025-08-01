<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="java.util.*, com.health.model.Patient" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Health Logger</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 40px 20px;
            background-color: #f9f9f9;
        }

        .form-container {
            max-width: 400px;
            margin: auto;
            background-color: #fff;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            text-align: center;
        }

        h2 {
            margin-bottom: 5px;
        }

        p.subtitle {
            margin-bottom: 30px;
            font-size: 14px;
            color: #666;
        }

        label {
            display: block;
            text-align: left;
            margin: 10px 0 5px;
            font-weight: bold;
        }

        input[type="text"], select {
            width: 100%;
            padding: 10px;
            margin-bottom: 20px;
            border: 1px solid #ccc;
            border-radius: 5px;
            font-size: 14px;
        }

        button[type="submit"] {
            background-color: #4CAF50;
            color: white;
            padding: 10px 30px;
            border: none;
            border-radius: 20px;
            font-size: 16px;
            cursor: pointer;
        }

        button[type="submit"]:hover {
            background-color: #45a049;
        }
    </style>
</head>
<body>

<div class="form-container">
    <h2>Health Logger</h2>
    <p class="subtitle">Add Patient's Vital Information</p>

    <form action="addVitals" method="post">
        <label for="patientId">Select Patient</label>
        <select name="patientId" id="patientId" required>
            <%
                List<Patient> patientList = (List<Patient>) request.getAttribute("patients");
                if (patientList != null) {
                    for (Patient p : patientList) {
            %>
                <option value="<%= p.getId() %>"><%= p.getName() %></option>
               
            <%
                    }
                }
            %>
        </select>

        <label for="bpLow">BP Low</label>
        <input type="text" name="bpLow" id="bpLow" required>

        <label for="bpHigh">BP High</label>
        <input type="text" name="bpHigh" id="bpHigh" required>

        <label for="spo2">SPO2</label>
        <input type="text" name="spo2" id="spo2" required>

        <button type="submit">Submit</button>
    </form>
</div>

</body>
</html>