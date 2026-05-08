package com.studentms.repository;

import com.studentms.entity.Student;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.Optional;

/**
 * StudentRepository - extends JpaRepository for built-in CRUD operations.
 * Spring Data JPA automatically generates the implementation at runtime.
 */
@Repository
public interface StudentRepository extends JpaRepository<Student, Long> {

    /**
     * Check if a student with the given email already exists.
     * Used for validation during create/update.
     */
    boolean existsByEmail(String email);

    /**
     * Check if another student (different ID) has the same email.
     * Used for update validation.
     */
    boolean existsByEmailAndIdNot(String email, Long id);

    /**
     * Find a student by email address.
     */
    Optional<Student> findByEmail(String email);
}
