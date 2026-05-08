package com.studentms.controller;

import com.studentms.dto.ApiResponse;
import com.studentms.dto.JwtResponse;
import com.studentms.dto.LoginRequest;
import com.studentms.dto.RegisterRequest;
import com.studentms.entity.AppUser;
import com.studentms.repository.AppUserRepository;
import com.studentms.security.JwtUtils;
import jakarta.validation.Valid;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.authentication.*;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.GrantedAuthority;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.Map;

/**
 * AuthController - handles login, logout, and registration.
 *
 * Endpoints:
 *   POST /api/auth/login    - Login and get JWT token
 *   POST /api/auth/register - Register a new user
 *   POST /api/auth/logout   - Logout (client-side)
 */
@RestController
@RequestMapping("/auth")
@CrossOrigin(origins = "http://localhost:3000")
public class AuthController {

    private static final Logger logger = LoggerFactory.getLogger(AuthController.class);

    @Autowired
    private AuthenticationManager authenticationManager;

    @Autowired
    private JwtUtils jwtUtils;

    @Autowired
    private AppUserRepository userRepository;

    @Autowired
    private PasswordEncoder passwordEncoder;

    /**
     * POST /api/auth/login
     * Authenticates user and returns a JWT token.
     */
    @PostMapping("/login")
    public ResponseEntity<ApiResponse<JwtResponse>> login(
            @Valid @RequestBody LoginRequest loginRequest) {

        logger.info("Login attempt for user: {}", loginRequest.getUsername());

        Authentication authentication = authenticationManager.authenticate(
                new UsernamePasswordAuthenticationToken(
                        loginRequest.getUsername(),
                        loginRequest.getPassword()
                )
        );

        SecurityContextHolder.getContext().setAuthentication(authentication);
        String jwt = jwtUtils.generateJwtToken(authentication);

        UserDetails userDetails = (UserDetails) authentication.getPrincipal();
        String role = userDetails.getAuthorities().stream()
                .map(GrantedAuthority::getAuthority)
                .findFirst()
                .orElse("ROLE_USER");

        logger.info("User '{}' logged in successfully with role: {}", loginRequest.getUsername(), role);

        JwtResponse jwtResponse = new JwtResponse(jwt, loginRequest.getUsername(), role);
        return ResponseEntity.ok(ApiResponse.success("Login successful", jwtResponse));
    }

    /**
     * POST /api/auth/register
     *
     * Register a new user account.
     * Role can be "ADMIN" or "USER" — defaults to "USER" if not provided.
     *
     * Request Body:
     * {
     *   "username": "john",
     *   "password": "john123",
     *   "role": "USER"
     * }
     */
    @PostMapping("/register")
    public ResponseEntity<ApiResponse<Map<String, String>>> register(
            @Valid @RequestBody RegisterRequest registerRequest) {

        logger.info("Registration attempt for username: {}", registerRequest.getUsername());

        // Check if username already taken
        if (userRepository.existsByUsername(registerRequest.getUsername())) {
            return ResponseEntity
                    .status(HttpStatus.CONFLICT)
                    .body(ApiResponse.error(
                            "Username '" + registerRequest.getUsername() + "' is already taken. Please choose another."));
        }

        // Determine role — default to USER if not provided
        String roleInput = registerRequest.getRole();
        String role = (roleInput != null && roleInput.equalsIgnoreCase("ADMIN"))
                ? "ROLE_ADMIN"
                : "ROLE_USER";

        // Build and save new user with BCrypt-encoded password
        AppUser newUser = AppUser.builder()
                .username(registerRequest.getUsername())
                .password(passwordEncoder.encode(registerRequest.getPassword()))
                .role(role)
                .enabled(true)
                .build();

        userRepository.save(newUser);
        logger.info("New user registered: '{}' with role: {}", registerRequest.getUsername(), role);

        // Return success — never send password back
        Map<String, String> responseData = new HashMap<>();
        responseData.put("username", registerRequest.getUsername());
        responseData.put("role", role);

        return ResponseEntity.status(HttpStatus.CREATED)
                .body(ApiResponse.success("User registered successfully! You can now login.", responseData));
    }

    /**
     * POST /api/auth/logout
     * JWT is stateless — client must discard the token.
     */
    @PostMapping("/logout")
    public ResponseEntity<ApiResponse<Void>> logout() {
        SecurityContextHolder.clearContext();
        logger.info("User logged out");
        return ResponseEntity.ok(
                ApiResponse.success("Logged out successfully. Please discard your token."));
    }
}
