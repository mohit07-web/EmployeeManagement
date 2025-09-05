<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ taglib uri="jakarta.tags.core" prefix="c" %>
    
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1"/>
  <title>Home | Employee Management</title>

  <!-- Bootstrap 4 CSS -->
  <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css"/>

  <!-- Custom External CSS -->
  <link rel="stylesheet" href="css/app.css"/>
</head>
<body>
<%@include file="header.jsp" %>

<!-- Page Content -->
<main class="container mt-4">

  <!-- Dashboard Cards -->
  <div class="row">
    <div class="col-md-4 mb-3">
      <div class="card text-white bg-primary shadow">
        <div class="card-body">
          <h5 class="card-title">Total Employees</h5>
          <p class="card-text fs-4">${totalEmployees}</p>
        </div>
      </div>
    </div>

    <div class="col-md-4 mb-3">
      <div class="card text-white bg-success shadow">
        <div class="card-body">
          <h5 class="card-title">Departments</h5>
          <p class="card-text fs-4">${departments}</p>
        </div>
      </div>
    </div>

    <div class="col-md-4 mb-3">
      <div class="card text-white bg-warning shadow">
        <div class="card-body">
          <h5 class="card-title">Working Employees</h5>
          <p class="card-text fs-4">${workingEmployees}</p>
        </div>
      </div>
    </div>
  </div>
</main>

 <!-- Bootstrap JS -->
<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script> -->
</body>
</html>
