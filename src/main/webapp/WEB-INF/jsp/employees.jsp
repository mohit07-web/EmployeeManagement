<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1"/>
<title>Employees</title>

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

		<h2>All Employees</h2>

		<table border="1" cellpadding="5" cellspacing="0">
			<tr>
				<th>ID</th>
				<th>Name</th>
				<th>Status</th>
				<th>Department</th>
				<th>Email</th>
				<th>Address</th>
				<th>Salary Status</th>
				<th>Action</th>
			</tr>
			<c:forEach var="emp" items="${employees}">
				<tr>
					<td>${emp.id}</td>
					<td>${emp.name}</td>
					<td>${emp.status}</td>
					<td>${emp.department.name}</td>
					<td>${emp.email}</td>
					<td>${emp.address}</td>
					<td>${emp.salaryStatus}</td>
					<td>
						<form action="employees/delete/${emp.id}" method="post"
							onsubmit="return confirm('Are you sure?');">
							<button type="submit">Delete</button>
						</form>
					</td>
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