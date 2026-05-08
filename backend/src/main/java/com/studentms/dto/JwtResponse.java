package com.studentms.dto;

import lombok.AllArgsConstructor;
import lombok.Data;

/**
 * DTO returned after successful authentication.
 * Contains the JWT token and user info.
 */
@Data
@AllArgsConstructor
public class JwtResponse {

    /** The JWT bearer token */
    private String token;

    /** Token type - always "Bearer" */
    private String type = "Bearer";

    /** Authenticated user's username */
    private String username;

    /** Authenticated user's role (ROLE_ADMIN or ROLE_USER) */
    private String role;

    public JwtResponse(String token, String username, String role) {
        this.token = token;
        this.username = username;
        this.role = role;
    }
}
