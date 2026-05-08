package com.studentms.entity;

import jakarta.persistence.*;
import lombok.*;

/**
 * AppUser Entity - represents authenticated users in the system.
 * Stores credentials and role (ADMIN or USER).
 */
@Entity
@Table(name = "app_users")
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class AppUser {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    /** Unique username for login */
    @Column(nullable = false, unique = true)
    private String username;

    /** BCrypt-encoded password */
    @Column(nullable = false)
    private String password;

    /**
     * Role of the user: ROLE_ADMIN or ROLE_USER.
     * ADMIN can perform all CRUD operations.
     * USER can only view student data.
     */
    @Column(nullable = false)
    private String role;

    /** Whether the account is active */
    @Column(nullable = false)
    @Builder.Default
    private boolean enabled = true;
}
