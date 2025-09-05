package com.employeeManagement.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.employeeManagement.dto.DepartmentDto;
import com.employeeManagement.dto.EmployeeDto;
import com.employeeManagement.entity.Department;
import com.employeeManagement.repository.DepartmentRepository;
import java.util.List;
import java.util.stream.Collectors;

@Service
public class DepartmentService {

    @Autowired
    private DepartmentRepository departmentRepo;

    // Get all departments with employees
    public List<DepartmentDto> getAllDepartmentsWithEmployees() {
        return departmentRepo.findAll().stream()
                .map(dept -> {
                    DepartmentDto dto = new DepartmentDto();
                    dto.setId(dept.getId());
                    dto.setName(dept.getName());

                    List<EmployeeDto> empList = dept.getEmployees().stream().map(emp -> {
                        EmployeeDto empDto = new EmployeeDto();
                        empDto.setId(emp.getId());
                        empDto.setName(emp.getName());
                        empDto.setStatus(emp.getStatus());
                        empDto.setEmail(emp.getEmail());
                        empDto.setAddress(emp.getAddress());
                        empDto.setSalaryStatus(emp.getSalaryStatus());
                        return empDto;
                    }).collect(Collectors.toList());

                    dto.setEmployees(empList);
                    return dto;
                })
                .collect(Collectors.toList());
    }

    // Add department
    public void addDepartment(DepartmentDto dto) {
        Department dept = new Department();
        dept.setName(dto.getName());
        departmentRepo.save(dept);
    }
    
 // Delete department
    public void deleteDepartment(Long id) {
        departmentRepo.deleteById(id);
    }

}
