<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ taglib uri="jakarta.tags.core" prefix="c"%>
    
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Dashboard</title>

  <!-- Bootstrap 4 CSS -->
  <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css"/>

  <!-- Custom External CSS -->
 <link rel="stylesheet" href="${pageContext.request.contextPath}/css/app.css"/>

</head>
<body>

<%@include file="admin-header.jsp"%>

<!-- Page Content -->
	<main class="container mt-4">

<h2>Admin Dashboard</h2>
<p>Total Employees: ${totalEmployees}</p>
<p>Total Departments: ${departments}</p>
<p>Total Present Today: ${presentToday}</p>
<p>Total Absent Today: ${absentToday}</p>
<p>Total Leave Today: ${leaveToday}</p>


<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
		<script
			src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>