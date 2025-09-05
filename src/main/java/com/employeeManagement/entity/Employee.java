package com.employeeManagement.entity;

import jakarta.persistence.*;

@Entity
@Table(name = "employees")
public class Employee {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String name;
    private String email;
    private String address;
    private String status; // Working / Leave
    private String salaryStatus; // Paid / Unpaid

    @ManyToOne
    @JoinColumn(name = "department_id")
    private Department department;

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

    public Department getDepartment() { return department; }
    public void setDepartment(Department department) { this.department = department; }
}
