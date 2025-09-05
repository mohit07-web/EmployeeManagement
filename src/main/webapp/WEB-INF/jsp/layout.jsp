<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<body>
  <div class="sidebar">
    <h2>EMS</h2>
    <a href="${ctx}/home">Dashboard</a>
    <a href="${ctx}/employees">Employees</a>
    <a href="${ctx}/departments">Departments</a>
    <a href="${ctx}/attendance">Attendance</a>
  </div>
  <div class="main-content">
    <jsp:insert page="${body}" />
  </div>
</body>

</body>
</html>