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
@RequestMapping("/admin")
public class AdminController {

    @Autowired
    private DepartmentService departmentService;

    @Autowired
    private EmployeeService employeeService;

    @Autowired
    private AttendanceService attendanceService;

    // ---------- Dashboard ----------
    @GetMapping("/dashboard")
    public String dashboard(Model model) {
        model.addAttribute("totalEmployees", employeeService.getAllEmployees().size());
        model.addAttribute("departments", departmentService.getAllDepartmentsWithEmployees().size());
       
        // Attendance Counts
        model.addAttribute("presentToday", attendanceService.countByStatusToday("Present"));
        model.addAttribute("absentToday", attendanceService.countByStatusToday("Absent"));
        model.addAttribute("leaveToday", attendanceService.countByStatusToday("Leave"));
        
        return "admin/dashboard";
    }

    // ---------- Departments ----------
    @GetMapping("/Departments")
    public String manageDepartments(Model model) {
        List<DepartmentDto> departments = departmentService.getAllDepartmentsWithEmployees();
        model.addAttribute("departments", departments);
        return "admin/manage-departments";
    }

    @PostMapping("/Departments/add")
    public String addDepartment(@RequestParam String name) {
        DepartmentDto dto = new DepartmentDto();
        dto.setName(name);
        departmentService.addDepartment(dto);
        return "redirect:/admin/Departments";
    }

    @PostMapping("/Departments/delete/{id}")
    public String deleteDepartment(@PathVariable Long id) {
        departmentService.deleteDepartment(id);
        return "redirect:/admin/Departments";
    }

    // ---------- Employees ----------
    @GetMapping("/Employees")
    public String manageEmployees(Model model) {
        model.addAttribute("employees", employeeService.getAllEmployees());
        model.addAttribute("departments", departmentService.getAllDepartmentsWithEmployees());
        return "admin/manage-employees";
    }

    @PostMapping("/Employees/add")
    public String addEmployee(EmployeeDto dto) {
        employeeService.saveEmployee(dto);
        return "redirect:/admin/Employees";
    }

    @PostMapping("/Employees/update")
    public String updateEmployee(EmployeeDto dto) {
        employeeService.saveEmployee(dto);
        return "redirect:/admin/Employees";
    }

    @PostMapping("/Employees/delete/{id}")
    public String deleteEmployee(@PathVariable Long id) {
        employeeService.deleteEmployee(id);
        return "redirect:/admin/Employees";
    }

    // ---------- Attendance ----------
    @GetMapping("/Attendance")
    public String manageAttendance(Model model) {
        model.addAttribute("employees", employeeService.getAllEmployees());
        model.addAttribute("attendanceList", attendanceService.getAttendanceByEmployee(null));
        return "admin/manage-attendance";
    }

    @PostMapping("/Attendance/add")
    public String addAttendance(@RequestParam Long employeeId,
                                @RequestParam String employeeName,
                                @RequestParam String status,
                                @RequestParam String date,
                                Model model) {

        EmployeeDto emp = employeeService.getEmployeeById(employeeId);

        if (emp == null || !emp.getName().equalsIgnoreCase(employeeName)) {
            model.addAttribute("error", "Employee ID & Name Both Are Different ");
            model.addAttribute("employees", employeeService.getAllEmployees());
            model.addAttribute("attendanceList", attendanceService.getAttendanceByEmployee(null));
            return "admin/manage-attendance";
        }

        AttendanceDto dto = new AttendanceDto();
        dto.setEmployee(emp);
        dto.setStatus(status);
        dto.setDate(LocalDate.parse(date));

        attendanceService.addAttendance(dto);

        model.addAttribute("success", "Attendance Added Successfully!");
        model.addAttribute("employees", employeeService.getAllEmployees());
        model.addAttribute("attendanceList", attendanceService.getAttendanceByEmployee(null));
        return "admin/manage-attendance";
    }

    @PostMapping("/Attendance/delete/{id}")
    public String deleteAttendance(@PathVariable Long id) {
        attendanceService.deleteAttendance(id);
        return "redirect:/admin/Attendance";
    }
}
