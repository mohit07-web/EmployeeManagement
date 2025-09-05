<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Attendance Report</title>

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

		<h2>Attendance Report</h2>
		<table border="1" cellpadding="5" cellspacing="0">
			<tr>
				<th>Employee</th>
				<th>Date</th>
				<th>Status</th>
			</tr>
			<c:forEach var="att" items="${attendanceList}">
				<tr>
					<td>${att.employee.name}</td>
					<td>${att.date}</td>
					<td>${att.status}</td>
				</tr>
			</c:forEach>
		</table>
		<a href="/">Back to Dashboard</a>

		<!-- Bootstrap JS -->
		<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
		<script
			src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>
		-->
</body>
</html>