CREATE DATABASE IF NOT EXISTS student_management;
USE student_management;

DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS students;

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    department VARCHAR(60) NOT NULL,
    admission_year YEAR NOT NULL
);

CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    credits TINYINT NOT NULL,
    CONSTRAINT chk_course_credits CHECK (credits BETWEEN 1 AND 6)
);

CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enrollment_date DATE NOT NULL,
    marks DECIMAL(5,2),
    CONSTRAINT fk_enrollment_student
        FOREIGN KEY (student_id) REFERENCES students(student_id),
    CONSTRAINT fk_enrollment_course
        FOREIGN KEY (course_id) REFERENCES courses(course_id),
    CONSTRAINT uq_student_course UNIQUE (student_id, course_id),
    CONSTRAINT chk_marks CHECK (marks IS NULL OR marks BETWEEN 0 AND 100)
);

INSERT INTO students (student_id, full_name, email, department, admission_year) VALUES
(101, 'Aarav Sharma', 'aarav@example.com', 'Computer Science', 2024),
(102, 'Diya Das', 'diya@example.com', 'Information Technology', 2024),
(103, 'Ishaan Roy', 'ishaan@example.com', 'Computer Science', 2025),
(104, 'Meera Sen', 'meera@example.com', 'Electronics', 2025),
(105, 'Kabir Ghosh', 'kabir@example.com', 'Information Technology', 2024);

INSERT INTO courses (course_id, course_name, credits) VALUES
(201, 'Database Management Systems', 4),
(202, 'Java Programming', 3),
(203, 'Computer Networks', 4),
(204, 'Data Structures', 4);

INSERT INTO enrollments (student_id, course_id, enrollment_date, marks) VALUES
(101, 201, '2026-07-10', 88.50),
(101, 202, '2026-07-11', 91.00),
(102, 201, '2026-07-10', 79.00),
(102, 203, '2026-07-12', 84.50),
(103, 202, '2026-07-15', 76.00),
(103, 204, '2026-07-16', 89.00),
(104, 203, '2026-07-18', 92.00),
(105, 201, '2026-07-20', 68.50);
