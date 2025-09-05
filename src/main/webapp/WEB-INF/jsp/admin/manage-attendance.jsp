<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Attendance Management</title>

<!-- Bootstrap 4 CSS -->
<link rel="stylesheet"
	href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" />

<!-- Custom External CSS -->
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/app.css"/>

</head>
<body>

	<%@include file="admin-header.jsp"%>

	<!-- Page Content -->
	<main class="container mt-4">

		<h2>Manage Attendance</h2>

		<form action="Attendance/add" method="post" >

			<!-- Employee ID -->
			<div class="form-group">
				<label>Employee ID</label> <input type="text" name="employeeId"
					class="form-control" required />
			</div>

			<!-- Employee Name -->
			<div class="form-group">
				<label>Employee Name</label> <input type="text" name="employeeName"
					class="form-control" required />
			</div>

			<!-- Date -->
			<div class="form-group">
				<label>Date</label> <input type="date" name="date"
					class="form-control" required />
			</div>

			<!-- Status -->
			<div class="form-group">
				<label>Status</label> <select name="status" class="form-control"
					required>
					<option value="Present">Present</option>
					<option value="Absent">Absent</option>
					<option value="Leave">Leave</option>
				</select>
			</div>

			<button type="submit" class="btn btn-primary">Add</button>
		</form>

		<!-- Error message -->
		<c:if test="${not empty error}">
			<div class="alert alert-danger">${error}</div>
		</c:if>

		<!-- Success message -->
		<c:if test="${not empty success}">
			<div class="alert alert-success">${success}</div>
		</c:if>
		<!-- Attendance Table -->
		<h3>All Attendance Records</h3>
		<table border="1" cellpadding="5" cellspacing="0">
			<tr>
				<th>Employee</th>
				<th>Date</th>
				<th>Status</th>
				<th>Action</th>
			</tr>
			<c:forEach var="att" items="${attendanceList}">
				<tr>
					<td>${att.employee.name}</td>
					<td>${att.date}</td>
					<td>${att.status}</td>
					<td>
						<form action="Attendance/delete/${att.id}" method="post"
							onsubmit="return confirm('Delete this record?');">
							<button type="submit">Delete</button>
						</form>
					</td>
				</tr>
			</c:forEach>
		</table>

		<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
		<script
			src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>