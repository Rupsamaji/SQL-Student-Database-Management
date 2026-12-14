USE student_management;

-- 1. Display all students.
SELECT * FROM students;

-- 2. Find students in the Computer Science department.
SELECT student_id, full_name, email
FROM students
WHERE department = 'Computer Science';

-- 3. Display students ordered by name.
SELECT * FROM students
ORDER BY full_name ASC;

-- 4. List departments without duplicates.
SELECT DISTINCT department
FROM students;

-- 5. Count students in each department.
SELECT department, COUNT(*) AS student_count
FROM students
GROUP BY department;

-- 6. Find departments having more than one student.
SELECT department, COUNT(*) AS student_count
FROM students
GROUP BY department
HAVING COUNT(*) > 1;

-- 7. Show each student's enrolled courses and marks (INNER JOIN).
SELECT s.full_name, c.course_name, e.marks
FROM enrollments e
INNER JOIN students s ON e.student_id = s.student_id
INNER JOIN courses c ON e.course_id = c.course_id
ORDER BY s.full_name;

-- 8. Show all students, including those without an enrollment (LEFT JOIN).
SELECT s.full_name, c.course_name
FROM students s
LEFT JOIN enrollments e ON s.student_id = e.student_id
LEFT JOIN courses c ON e.course_id = c.course_id;

-- 9. Calculate average marks for each course.
SELECT c.course_name, ROUND(AVG(e.marks), 2) AS average_marks
FROM courses c
INNER JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name;

-- 10. Find students scoring above the overall average mark.
SELECT DISTINCT s.student_id, s.full_name
FROM students s
INNER JOIN enrollments e ON s.student_id = e.student_id
WHERE e.marks > (SELECT AVG(marks) FROM enrollments);

-- 11. Insert a new student (use an unused student_id and email).
-- INSERT INTO students (student_id, full_name, email, department, admission_year)
-- VALUES (106, 'Nisha Paul', 'nisha@example.com', 'Computer Science', 2026);

-- 12. Update a student's department.
-- UPDATE students
-- SET department = 'Information Technology'
-- WHERE student_id = 104;

-- 13. Delete an enrollment (the student and course records remain).
-- DELETE FROM enrollments
-- WHERE enrollment_id = 8;

-- 14. Find students who have not enrolled in any course.
SELECT s.student_id, s.full_name
FROM students s
LEFT JOIN enrollments e ON s.student_id = e.student_id
WHERE e.enrollment_id IS NULL;
