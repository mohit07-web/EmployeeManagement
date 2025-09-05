package com.employeeManagement.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import com.employeeManagement.dto.*;
import com.employeeManagement.service.*;
import java.time.LocalDate;
import java.util.List;

@Controller
public class MyController {

	@Autowired
	private DepartmentService departmentService;

	@Autowired
	private EmployeeService employeeService;

	@Autowired
	private AttendanceService attendanceService;

	@GetMapping({ "/", "/home" })
	public String home(Model model) {
		model.addAttribute("totalEmployees", employeeService.getAllEmployees().size());
		model.addAttribute("departments", departmentService.getAllDepartmentsWithEmployees().size());
		model.addAttribute("workingEmployees", employeeService.getWorkingEmployeesCount());

		return "home";
	}

	// ---------- Departments ----------
	@GetMapping("/departments")
	public String departments(Model model) {
		List<DepartmentDto> list = departmentService.getAllDepartmentsWithEmployees();
		model.addAttribute("departments", list);
		return "departments";
	}

	@PostMapping("/departments/add")
	public String addDepartment(@RequestParam String name) {
		DepartmentDto dto = new DepartmentDto();
		dto.setName(name);
		departmentService.addDepartment(dto);
		return "redirect:/departments";
	}

	// ---------- Employees ----------
	@GetMapping("/employees")
	public String employees(Model model) {
		List<EmployeeDto> allEmployees = employeeService.getAllEmployees();
		model.addAttribute("employees", allEmployees);
		return "employees";
	}

	@PostMapping("/employees/delete/{id}")
	public String deleteEmployee(@PathVariable Long id) {
		employeeService.deleteEmployee(id);
		return "redirect:/employees";
	}

	// ---------- Attendance ----------
	@GetMapping("/attendance")
	public String attendancePage(Model model) {
		model.addAttribute("employees", employeeService.getAllEmployees());
		return "attendance";
	}

	@PostMapping("/attendance/add")
	public String addAttendance(@RequestParam Long employeeId, @RequestParam String employeeName,
			@RequestParam String status, @RequestParam String date, Model model) {

		EmployeeDto emp = employeeService.getEmployeeById(employeeId);

		if (emp == null || !emp.getName().equalsIgnoreCase(employeeName)) {
			model.addAttribute("error", "Employee ID & Name Both Are Different");
			return "attendance"; 
		}
		AttendanceDto dto = new AttendanceDto();
		dto.setEmployee(emp);
		dto.setStatus(status);
		dto.setDate(LocalDate.parse(date));

		attendanceService.addAttendance(dto);
		 model.addAttribute("success", "Attendance Marked Successfully!");
		return "attendance";
	}

	@GetMapping("/report")
	public String attendanceReport(Model model) {
		List<AttendanceDto> allAttendance = attendanceService.getAttendanceByEmployee(null);
		model.addAttribute("attendanceList", allAttendance);
		return "attendance-report";
	}
}
