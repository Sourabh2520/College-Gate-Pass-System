package com.studentms;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@SpringBootApplication
public class StudentManagementSystemApplication {

    public static void main(String[] args) {
        SpringApplication.run(StudentManagementSystemApplication.class, args);
        System.out.println("===========================================");
        System.out.println("  Student Management System Started!       ");
        System.out.println("  Backend running at: http://localhost:8080/api");
        System.out.println("===========================================");
    }
}
