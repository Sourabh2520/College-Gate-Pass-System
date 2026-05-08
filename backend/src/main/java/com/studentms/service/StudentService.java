package com.studentms.service;

import com.studentms.entity.Student;
import java.util.List;

/**
 * StudentService - defines the business logic contract for Student operations.
 * All CRUD operations go through this service layer before hitting the repository.
 */
public interface StudentService {

    /** Create a new student */
    Student createStudent(Student student);

    /** Retrieve all students */
    List<Student> getAllStudents();

    /** Retrieve a student by their ID */
    Student getStudentById(Long id);

    /** Update an existing student */
    Student updateStudent(Long id, Student studentDetails);

    /** Delete a student by their ID */
    void deleteStudent(Long id);
}
