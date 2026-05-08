package com.studentms.repository;

import com.studentms.entity.AppUser;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.Optional;

/**
 * AppUserRepository - provides database access for AppUser entities.
 */
@Repository
public interface AppUserRepository extends JpaRepository<AppUser, Long> {

    /**
     * Find a user by their username (used during authentication).
     */
    Optional<AppUser> findByUsername(String username);

    /**
     * Check if a user with the given username already exists.
     */
    boolean existsByUsername(String username);
}
