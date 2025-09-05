<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ taglib uri="jakarta.tags.core" prefix="c"%>
    
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Department Management</title>

  <!-- Bootstrap 4 CSS -->
  <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css"/>

  <!-- Custom External CSS -->
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/app.css"/>

</head>
<body>

<%@include file="admin-header.jsp"%>

<!-- Page Content -->
	<main class="container mt-4">

<h2>Departments</h2>
<form action="Departments/add" method="post">
    <input type="text" name="name" placeholder="Department Name" required />
    <button type="submit">Add</button>
</form>

<c:forEach var="dept" items="${departments}">
    <h3>${dept.name}</h3>
    <form action="Departments/delete/${dept.id}" method="post" onsubmit="return confirm('Delete this department?');">
        <button type="submit">Delete</button>
    </form>
    <ul>
        <c:forEach var="emp" items="${dept.employees}">
            <li>${emp.name} (${emp.status})</li>
        </c:forEach>
    </ul>
</c:forEach>

<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
		<script
			src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>