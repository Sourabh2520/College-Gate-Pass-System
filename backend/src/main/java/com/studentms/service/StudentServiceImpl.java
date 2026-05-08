package com.studentms.service;

import com.studentms.entity.Student;
import com.studentms.exception.ResourceNotFoundException;
import com.studentms.repository.StudentRepository;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

/**
 * StudentServiceImpl - implements the StudentService interface.
 * Contains all business logic for student CRUD operations.
 * Uses @Transactional for proper database transaction management.
 */
@Service
@Transactional
public class StudentServiceImpl implements StudentService {

    private static final Logger logger = LoggerFactory.getLogger(StudentServiceImpl.class);

    @Autowired
    private StudentRepository studentRepository;

    /**
     * Create a new student.
     * Validates that the email is not already taken before saving.
     */
    @Override
    public Student createStudent(Student student) {
        logger.info("Creating new student with email: {}", student.getEmail());

        // Check for duplicate email
        if (studentRepository.existsByEmail(student.getEmail())) {
            throw new IllegalArgumentException(
                    "A student with email '" + student.getEmail() + "' already exists");
        }

        Student savedStudent = studentRepository.save(student);
        logger.info("Student created successfully with ID: {}", savedStudent.getId());
        return savedStudent;
    }

    /**
     * Retrieve all students from the database.
     */
    @Override
    @Transactional(readOnly = true)
    public List<Student> getAllStudents() {
        logger.info("Fetching all students");
        return studentRepository.findAll();
    }

    /**
     * Retrieve a single student by ID.
     * Throws ResourceNotFoundException if not found.
     */
    @Override
    @Transactional(readOnly = true)
    public Student getStudentById(Long id) {
        logger.info("Fetching student with ID: {}", id);
        return studentRepository.findById(id)
                .orElseThrow(() ->
                        new ResourceNotFoundException("Student", "id", id));
    }

    /**
     * Update an existing student's details.
     * Validates email uniqueness (excluding the current student's own email).
     */
    @Override
    public Student updateStudent(Long id, Student studentDetails) {
        logger.info("Updating student with ID: {}", id);

        // Ensure student exists
        Student existingStudent = getStudentById(id);

        // Check if email is taken by another student
        if (studentRepository.existsByEmailAndIdNot(studentDetails.getEmail(), id)) {
            throw new IllegalArgumentException(
                    "Email '" + studentDetails.getEmail() + "' is already used by another student");
        }

        // Update fields
        existingStudent.setName(studentDetails.getName());
        existingStudent.setEmail(studentDetails.getEmail());
        existingStudent.setCourse(studentDetails.getCourse());
        existingStudent.setMobile(studentDetails.getMobile());

        Student updatedStudent = studentRepository.save(existingStudent);
        logger.info("Student updated successfully with ID: {}", updatedStudent.getId());
        return updatedStudent;
    }

    /**
     * Delete a student by ID.
     * Throws ResourceNotFoundException if student doesn't exist.
     */
    @Override
    public void deleteStudent(Long id) {
        logger.info("Deleting student with ID: {}", id);

        // Verify student exists before deleting
        Student student = getStudentById(id);
        studentRepository.delete(student);
        logger.info("Student deleted successfully with ID: {}", id);
    }
}
