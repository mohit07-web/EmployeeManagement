<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Attendance</title>

<!-- Bootstrap 4 CSS -->
<link rel="stylesheet"
	href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" />

<!-- Custom External CSS -->
<link rel="stylesheet" href="css/app.css" />
</head>
<body>

	<%@include file="header.jsp"%>

	<!-- Page Content -->
	<main class="container mt-4">

		<h2>Mark Attendance</h2>
		<form action="attendance/add" method="post">
			<!-- Employee ID -->
			<div class="form-group">
				<label for="employeeId">Employee ID</label> <input type="number"
					name="employeeId" class="form-control" required />
			</div>

			<!-- Employee Name -->
			<div class="form-group">
				<label for="employeeName">Employee Name</label> <input type="text"
					name="employeeName" class="form-control" required />
			</div>

			<!-- Date -->
			<div class="form-group">
				<label for="date">Date</label> <input type="date" name="date"
					class="form-control" required />
			</div>

			<!-- Status -->
			<div class="form-group">
				<label for="status">Status</label> <select name="status"
					class="form-control" required>
					<option value="Present">Present</option>
					<option value="Absent">Absent</option>
					<option value="Leave">Leave</option>
				</select>
			</div>

			<button type="submit" class="btn btn-primary">Mark
				Attendance</button>
		</form>

		<!-- Error message -->
		<c:if test="${not empty error}">
			<div class="alert alert-danger mt-3">${error}</div>
		</c:if>

		<!-- Success message -->
		<c:if test="${not empty success}">
			<div class="alert alert-success mt-3">${success}</div>
		</c:if>
		<a href="/">Back to Dashboard</a>

		<!-- Bootstrap JS -->
		<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
		<script
			src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>
		-->
</body>
</html>