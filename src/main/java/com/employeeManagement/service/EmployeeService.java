package com.employeeManagement.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.employeeManagement.dto.EmployeeDto;
import com.employeeManagement.dto.DepartmentDto;
import com.employeeManagement.entity.Department;
import com.employeeManagement.entity.Employee;
import com.employeeManagement.repository.EmployeeRepository;

import java.util.List;
import java.util.stream.Collectors;

@Service
public class EmployeeService {

    @Autowired
    private EmployeeRepository employeeRepo;

    // Get all employees
    public List<EmployeeDto> getAllEmployees() {
        return employeeRepo.findAll().stream()
                .map(this::convertToDto)
                .collect(Collectors.toList());
    }

    // Get employee by ID
    public EmployeeDto getEmployeeById(Long id) {
        return employeeRepo.findById(id).map(this::convertToDto).orElse(null);
    }

    // Add or update employee
    public void saveEmployee(EmployeeDto dto) {
        Employee emp = new Employee();
        emp.setId(dto.getId());
        emp.setName(dto.getName());
        emp.setEmail(dto.getEmail());
        emp.setAddress(dto.getAddress());
        emp.setStatus(dto.getStatus());
        emp.setSalaryStatus(dto.getSalaryStatus());

        if (dto.getDepartment() != null) {       
            Department dept = new Department();  
            dept.setId(dto.getDepartment().getId()); 
            emp.setDepartment(dept);             
        }

        employeeRepo.save(emp);
    }

    // Delete employee
    public void deleteEmployee(Long id) {
        employeeRepo.deleteById(id);
    }
    
 // Count working employees
    public long getWorkingEmployeesCount() {
        return employeeRepo.countByStatus("Working");  
        // यह method repository में define करना होगा
    }

    // Convert Entity to DTO
    private EmployeeDto convertToDto(Employee emp) {
        EmployeeDto dto = new EmployeeDto();
        dto.setId(emp.getId());
        dto.setName(emp.getName());
        dto.setEmail(emp.getEmail());
        dto.setAddress(emp.getAddress());
        dto.setStatus(emp.getStatus());
        dto.setSalaryStatus(emp.getSalaryStatus());

        if (emp.getDepartment() != null) {
            DepartmentDto deptDto = new DepartmentDto();
            deptDto.setId(emp.getDepartment().getId());
            deptDto.setName(emp.getDepartment().getName());
            dto.setDepartment(deptDto);
        }

        return dto;
    }
}
