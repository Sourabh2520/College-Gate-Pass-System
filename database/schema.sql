-- ============================================================
-- Student Management System - MySQL Database Schema
-- ============================================================
-- Run this script BEFORE starting the Spring Boot application
-- (Spring Boot will auto-create tables via Hibernate, but this
--  script ensures the database exists with sample data)
-- ============================================================

-- Create database
CREATE DATABASE IF NOT EXISTS student_db
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE student_db;

-- ============================================================
-- Drop tables if they exist (for fresh setup)
-- ============================================================
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS app_users;

-- ============================================================
-- Table: app_users
-- Stores login credentials and roles for the system users
-- ============================================================
CREATE TABLE app_users (
    id       BIGINT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50)  NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,      -- BCrypt encoded
    role     VARCHAR(20)  NOT NULL,      -- ROLE_ADMIN or ROLE_USER
    enabled  TINYINT(1)   NOT NULL DEFAULT 1,
    CONSTRAINT chk_role CHECK (role IN ('ROLE_ADMIN', 'ROLE_USER'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ============================================================
-- Table: students
-- Stores student information
-- ============================================================
CREATE TABLE students (
    id      BIGINT AUTO_INCREMENT PRIMARY KEY,
    name    VARCHAR(100) NOT NULL,
    email   VARCHAR(150) NOT NULL UNIQUE,
    course  VARCHAR(100) NOT NULL,
    mobile  VARCHAR(10)  NOT NULL,
    CONSTRAINT chk_mobile CHECK (mobile REGEXP '^[0-9]{10}$')
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ============================================================
-- Default Users
-- NOTE: Passwords are BCrypt-encoded.
-- admin / admin123  →  ROLE_ADMIN
-- user  / user123   →  ROLE_USER
--
-- These are also auto-created by DataInitializer.java on boot.
-- Only insert here if you want to pre-seed without running the app.
-- ============================================================
INSERT INTO app_users (username, password, role, enabled) VALUES
(
    'admin',
    '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBpwTTyU2oRZ8W',  -- admin123
    'ROLE_ADMIN',
    1
),
(
    'user',
    '$2a$10$GRLdNijSQMUvl/au9ofL.eDwmoohzzS7.rmNSJZ.0FxO/BTk76klW',   -- user123
    'ROLE_USER',
    1
);

-- ============================================================
-- Sample Student Data
-- ============================================================
INSERT INTO students (name, email, course, mobile) VALUES
('Aarav Sharma',    'aarav.sharma@example.com',    'B.Tech Computer Science',   '9876543210'),
('Priya Patel',     'priya.patel@example.com',     'B.Sc Data Science',         '9123456780'),
('Rohit Verma',     'rohit.verma@example.com',     'MBA Business Analytics',    '9988776655'),
('Sneha Iyer',      'sneha.iyer@example.com',      'B.Tech Electronics',        '9876541230'),
('Karan Mehta',     'karan.mehta@example.com',     'M.Tech AI & ML',            '9001122334'),
('Ananya Reddy',    'ananya.reddy@example.com',    'BCA',                       '9765432100'),
('Vikram Singh',    'vikram.singh@example.com',    'B.Sc Mathematics',          '9812345670'),
('Pooja Desai',     'pooja.desai@example.com',     'MBA Finance',               '9900112233'),
('Arjun Nair',      'arjun.nair@example.com',      'B.Tech Civil Engineering',  '9123409876'),
('Divya Gupta',     'divya.gupta@example.com',     'M.Sc Statistics',           '9876512340');

-- ============================================================
-- Verify inserts
-- ============================================================
SELECT 'Users created:' AS info, COUNT(*) AS count FROM app_users;
SELECT 'Students created:' AS info, COUNT(*) AS count FROM students;
