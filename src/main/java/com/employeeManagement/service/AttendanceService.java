package com.employeeManagement.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.employeeManagement.dto.AttendanceDto;
import com.employeeManagement.dto.EmployeeDto;
import com.employeeManagement.entity.Attendance;
import com.employeeManagement.entity.Employee;
import com.employeeManagement.repository.AttendanceRepository;

import java.time.LocalDate;
import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;
@Service
public class AttendanceService {

    @Autowired
    private AttendanceRepository attendanceRepo;

    // Add or Update attendance
    public void addAttendance(AttendanceDto dto) {
        Long empId = dto.getEmployee().getId();
        LocalDate date = dto.getDate();

        // Check if attendance already exists
        Optional<Attendance> existing = attendanceRepo.findByEmployeeIdAndDate(empId, date);

        Attendance attendance;
        if (existing.isPresent()) {
            // Update existing
            attendance = existing.get();
            attendance.setStatus(dto.getStatus());
        } else {
            // Create new
            attendance = new Attendance();
            attendance.setDate(date);
            attendance.setStatus(dto.getStatus());

            Employee emp = new Employee();
            emp.setId(empId);
            attendance.setEmployee(emp);
        }

        attendanceRepo.save(attendance);
    }

    // Get attendance by employee
    public List<AttendanceDto> getAttendanceByEmployee(Long employeeId) {
        List<Attendance> list;
        if (employeeId == null) {
            list = attendanceRepo.findAll();
        } else {
            list = attendanceRepo.findByEmployeeId(employeeId);
        }

        return list.stream().map(this::convertToDto).collect(Collectors.toList());
    }

    private AttendanceDto convertToDto(Attendance att) {
        AttendanceDto dto = new AttendanceDto();
        dto.setId(att.getId());
        dto.setDate(att.getDate());
        dto.setStatus(att.getStatus());

        EmployeeDto empDto = new EmployeeDto();
        empDto.setId(att.getEmployee().getId());
        empDto.setName(att.getEmployee().getName());
        dto.setEmployee(empDto);

        return dto;
    }
    
 // Count by status for today
    public long countByStatusToday(String status) {
        LocalDate today = LocalDate.now();
        return attendanceRepo.findByDate(today).stream()
                .filter(a -> a.getStatus().equalsIgnoreCase(status))
                .count();
    }


    // Delete attendance
    public void deleteAttendance(Long id) {
        attendanceRepo.deleteById(id);
    }
}
