<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Employee Management</title>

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

		<h2>Manage Employees</h2>

		<!-- Add Employee Form -->
		<h3>Add New Employee</h3>
		<form action="Employees/add" method="post">
			<input type="text" name="name" placeholder="Name" required /> <input
				type="email" name="email" placeholder="Email" required /> <input
				type="text" name="address" placeholder="Address" required /> <select
				name="status">
				<option value="Working">Working</option>
				<option value="Leave">Leave</option>
			</select> <select name="salaryStatus">
				<option value="Paid">Paid</option>
				<option value="Unpaid">Unpaid</option>
			</select> <select name="department.id">
				<c:forEach var="dept" items="${departments}">
					<option value="${dept.id}">${dept.name}</option>
				</c:forEach>
			</select>
			<button type="submit">Add</button>
		</form>

		<!-- Employees Table -->
		<h3>All Employees</h3>
		<table border="1" cellpadding="5" cellspacing="0">
			<tr>
				<th>ID</th>
				<th>Name</th>
				<th>Status</th>
				<th>Department</th>
				<th>Email</th>
				<th>Address</th>
				<th>Salary Status</th>
				<th>Edit</th>
				<th>Logout</th>
			</tr>
			<c:forEach var="emp" items="${employees}">
				<tr>
					<form action="Employees/update" method="post">
				<td>
					<input type="hidden" name="id" value="${emp.id}" />
					${emp.id}
				</td>
				<td><input type="text" name="name" value="${emp.name}" /></td>
				<td>
					<select name="status">
						<option value="Working" ${emp.status == 'Working' ? 'selected' : ''}>Working</option>
						<option value="Leave" ${emp.status == 'Leave' ? 'selected' : ''}>Leave</option>
					</select>
				</td>
				<td>
					<select name="department.id">
						<c:forEach var="dept" items="${departments}">
							<option value="${dept.id}" ${dept.id == emp.department.id ? 'selected' : ''}>${dept.name}</option>
						</c:forEach>
					</select>
				</td>
				<td><input type="email" name="email" value="${emp.email}" /></td>
				<td><input type="text" name="address" value="${emp.address}" /></td>
				<td>
					<select name="salaryStatus">
						<option value="Paid" ${emp.salaryStatus == 'Paid' ? 'selected' : ''}>Paid</option>
						<option value="Unpaid" ${emp.salaryStatus == 'Unpaid' ? 'selected' : ''}>Unpaid</option>
					</select>
				</td>
				<td>
					<button type="submit">Update</button>
				</td>
			</form>
					<td>
						<form action="Employees/delete/${emp.id}" method="post"
							onsubmit="return confirm('Delete this employee?');">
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