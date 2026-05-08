package com.studentms.controller;

import com.studentms.dto.ApiResponse;
import com.studentms.entity.Student;
import com.studentms.service.StudentService;
import jakarta.validation.Valid;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * StudentController - exposes REST API endpoints for student CRUD operations.
 *
 * Base URL: /api/students
 *
 * Endpoints:
 *   GET    /api/students         - Get all students       (ADMIN, USER)
 *   GET    /api/students/{id}    - Get student by ID      (ADMIN, USER)
 *   POST   /api/students         - Create new student     (ADMIN only)
 *   PUT    /api/students/{id}    - Update student         (ADMIN only)
 *   DELETE /api/students/{id}    - Delete student         (ADMIN only)
 */
@RestController
@RequestMapping("/students")
@CrossOrigin(origins = "http://localhost:3000")
public class StudentController {

    private static final Logger logger = LoggerFactory.getLogger(StudentController.class);

    @Autowired
    private StudentService studentService;

    /**
     * GET /api/students
     * Returns a list of all students.
     * Accessible by both ADMIN and USER roles.
     */
    @GetMapping
    @PreAuthorize("hasAnyRole('ADMIN', 'USER')")
    public ResponseEntity<ApiResponse<List<Student>>> getAllStudents() {
        logger.info("GET /students - fetching all students");
        List<Student> students = studentService.getAllStudents();
        return ResponseEntity.ok(
                ApiResponse.success("Students fetched successfully", students));
    }

    /**
     * GET /api/students/{id}
     * Returns a single student by their ID.
     */
    @GetMapping("/{id}")
    @PreAuthorize("hasAnyRole('ADMIN', 'USER')")
    public ResponseEntity<ApiResponse<Student>> getStudentById(@PathVariable Long id) {
        logger.info("GET /students/{} - fetching student by ID", id);
        Student student = studentService.getStudentById(id);
        return ResponseEntity.ok(
                ApiResponse.success("Student fetched successfully", student));
    }

    /**
     * POST /api/students
     * Creates a new student.
     * Requires ADMIN role.
     * Uses @Valid to trigger bean validation on the Student entity.
     */
    @PostMapping
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<ApiResponse<Student>> createStudent(
            @Valid @RequestBody Student student) {
        logger.info("POST /students - creating student: {}", student.getName());
        Student created = studentService.createStudent(student);
        return ResponseEntity.status(HttpStatus.CREATED)
                .body(ApiResponse.success("Student created successfully", created));
    }

    /**
     * PUT /api/students/{id}
     * Updates an existing student by ID.
     * Requires ADMIN role.
     */
    @PutMapping("/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<ApiResponse<Student>> updateStudent(
            @PathVariable Long id,
            @Valid @RequestBody Student studentDetails) {
        logger.info("PUT /students/{} - updating student", id);
        Student updated = studentService.updateStudent(id, studentDetails);
        return ResponseEntity.ok(
                ApiResponse.success("Student updated successfully", updated));
    }

    /**
     * DELETE /api/students/{id}
     * Deletes a student by ID.
     * Requires ADMIN role.
     */
    @DeleteMapping("/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<ApiResponse<Void>> deleteStudent(@PathVariable Long id) {
        logger.info("DELETE /students/{} - deleting student", id);
        studentService.deleteStudent(id);
        return ResponseEntity.ok(
                ApiResponse.success("Student deleted successfully"));
    }
}
