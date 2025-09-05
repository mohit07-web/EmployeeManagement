package com.employeeManagement.dto;

public class EmployeeDto {

    private Long id;
    private String name;
    private String email;
    private String address;
    private String status;
    private String salaryStatus;
    private DepartmentDto department;

    // Getters & Setters
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getAddress() { return address; }
    public void setAddress(String address) { this.address = address; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public String getSalaryStatus() { return salaryStatus; }
    public void setSalaryStatus(String salaryStatus) { this.salaryStatus = salaryStatus; }

    public DepartmentDto getDepartment() { return department; }
    public void setDepartment(DepartmentDto department) { this.department = department; }
}
