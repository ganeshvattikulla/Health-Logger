<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Home - Health Logger</title>
<style>
body {
	font-family: Arial, sans-serif;
	text-align: center;
	margin-top: 100px;
}

h1 {
	font-size: 28px;
	margin-bottom: 10px;
}

h2 {
	font-size: 18px;
	font-weight: normal;
	color: #666;
	margin-bottom: 40px;
}

.button-container {
	display: flex;
	flex-direction: column;
	align-items: center;
	gap: 20px;
}

.btn {
	padding: 15px 30px;
	font-size: 16px;
	border: none;
	border-radius: 8px;
	background-color: #e0e0e0;
	cursor: pointer;
	transition: background-color 0.3s;
}

.btn:hover {
	background-color: #d5d5d5;
}
</style>
</head>
<body>
	<h1>Health Logger</h1>
	<h2>Developed by Ganesh</h2>

	<div class="button-container">
		<form action="viewPatients" method="get">
			<button class="btn" type="submit">Manage Patients</button>
		</form>
		<form action="manageVitals" method="get">
			<button class="btn" type="submit">Manage Vitals</button>
		</form>

	</div>
</body>
</html>