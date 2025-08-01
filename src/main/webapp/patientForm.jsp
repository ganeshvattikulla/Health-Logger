<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="com.health.model.Patient" %>
<%@ page session="true" %>
<%
    if (session.getAttribute("doctor") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    Patient patient = (Patient) request.getAttribute("patient");
    boolean isUpdate = (patient != null);
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title><%= isUpdate ? "Update" : "Add" %> Patient</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            padding: 0px;
            height:100%;
            overflow:hidden;
        }
        .title-container {
            text-align: center;
            margin-bottom: 30px;
        }

        .title-container h1 {
            margin: 0;
            font-size: 36px;
            font-weight: bold;
        }

        .title-container p {
            margin: 5px 0;
            font-size: 16px;
            color: gray;
        }

        /*h2 {
            text-align: center;
            margin-bottom: 30px;
        }*/


        form {
            max-width: 600px;
            margin: auto;
        }

        label {
            display: block;
            margin: 10px 0 5px;
        }

        input[type="text"],
        input[type="number"],
        input[type="email"],
        textarea,
        select {
            width: 100%;
            padding: 8px;
            font-size: 14px;
            box-sizing: border-box;
        }

        textarea {
            resize: vertical;
            height: 80px;
        }

        .gender-options {
            margin: 10px 0;
        }

        .gender-options input {
            margin-right: 5px;
        }

        button {
            margin-top: 20px;
            padding: 10px 20px;
            font-size: 14px;
            background-color: #e0e0e0;
            border: none;
            cursor: pointer;
            border-radius: 5px;
        }

        button:hover {
            background-color: #ccc;
        }
    </style>
</head>
<body>
<%
    String error = (String) request.getAttribute("error");
    if (error != null) {
%>
    <p style="color: red; text-align: center;"><%= error %></p>
<%
    }
%>

 	<div class="title-container">
        <h1>Health Logger</h1>
        <p>Add/Update Patient Information</p>
    </div>

    <form action="<%= isUpdate ? "updatePatient" : "addPatient" %>" method="post">
        <% if (isUpdate) { %>
            <input type="hidden" name="id" value="<%= patient.getId() %>">
        <% } %>

        <label for="name">Name</label>
        <input type="text" id="name" name="name" required value="<%= isUpdate ? patient.getName() : "" %>">

        <label for="email">Email</label>
        <input type="email" id="email" name="email" required value="<%= isUpdate ? patient.getEmail() : "" %>">

        <label for="phone">Phone</label>
        <input type="text" id="phone" name="phone" required value="<%= isUpdate ? patient.getPhone() : "" %>">
        
        <label for="age">Age</label>
        <input type="number" id="age" name="age" required min="0" value="<%= isUpdate ? patient.getAge() : "" %>">
        
        <label for="diagnosis">Diagnosis</label>
        <input type="text" id="diagnosis" name="diagnosis" required value="<%= isUpdate ? patient.getDiagnosis() : "" %>">

        <label for="remarks">Remarks</label>
        <textarea id="remarks" name="remarks" placeholder="Medical history or remarks..."><%= isUpdate ? patient.getRemarks() : "" %></textarea>

        <label>Gender</label>
        <div class="gender-options">
            <input type="radio" id="male" name="gender" value="Male" <%= isUpdate && "Male".equalsIgnoreCase(patient.getGender()) ? "checked" : "" %>>
            <label for="male" style="display:inline;">Male</label>
           <!-- &nbsp;&nbsp;--><br>
            <input type="radio" id="female" name="gender" value="Female" <%= isUpdate && "Female".equalsIgnoreCase(patient.getGender()) ? "checked" : "" %>>
            <label for="female" style="display:inline;">Female</label>
        </div>

        <button type="submit"><%= isUpdate ? "Update" : "Add" %> Patient</button>
    </form>

</body>
</html>
