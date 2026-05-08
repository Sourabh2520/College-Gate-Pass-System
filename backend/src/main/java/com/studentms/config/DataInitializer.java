package com.studentms.config;

import com.studentms.entity.AppUser;
import com.studentms.repository.AppUserRepository;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.CommandLineRunner;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Component;

/**
 * DataInitializer - runs on application startup to seed default users.
 * Creates admin and user accounts if they don't already exist.
 *
 * Default credentials:
 * - Admin: username=admin, password=admin123
 * - User:  username=user,  password=user123
 */
@Component
public class DataInitializer implements CommandLineRunner {

    private static final Logger logger = LoggerFactory.getLogger(DataInitializer.class);

    @Autowired
    private AppUserRepository userRepository;

    @Autowired
    private PasswordEncoder passwordEncoder;

    @Override
    public void run(String... args) {
        // Create default ADMIN user if not exists
        if (!userRepository.existsByUsername("admin")) {
            AppUser admin = AppUser.builder()
                    .username("admin")
                    .password(passwordEncoder.encode("admin123"))
                    .role("ROLE_ADMIN")
                    .enabled(true)
                    .build();
            userRepository.save(admin);
            logger.info("Default ADMIN user created: username=admin, password=admin123");
        }

        // Create default regular USER if not exists
        if (!userRepository.existsByUsername("user")) {
            AppUser user = AppUser.builder()
                    .username("user")
                    .password(passwordEncoder.encode("user123"))
                    .role("ROLE_USER")
                    .enabled(true)
                    .build();
            userRepository.save(user);
            logger.info("Default USER created: username=user, password=user123");
        }

        logger.info("Data initialization complete.");
    }
}
