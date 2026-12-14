-- Oracle SQL practice queries for the Student Management Project

-- 1. Display all students
SELECT * FROM students;

-- 2. Filter students by department
SELECT student_id, full_name, department
FROM students
WHERE department = 'Computer Science';

-- 3. Sort students by name
SELECT student_id, full_name
FROM students
ORDER BY full_name;

-- 4. Display distinct departments
SELECT DISTINCT department
FROM students;

-- 5. Join students, enrollments, and courses
SELECT s.full_name, c.course_name, e.enrollment_date, e.marks
FROM students s
JOIN enrollments e ON e.student_id = s.student_id
JOIN courses c ON c.course_id = e.course_id
ORDER BY s.full_name;

-- 6. Count students in each department
SELECT department, COUNT(*) AS student_count
FROM students
GROUP BY department;

-- 7. Average marks for each course
SELECT c.course_name, ROUND(AVG(e.marks), 2) AS average_marks
FROM courses c
JOIN enrollments e ON e.course_id = c.course_id
GROUP BY c.course_name;

-- 8. Courses with average marks above 80
SELECT c.course_name, AVG(e.marks) AS average_marks
FROM courses c
JOIN enrollments e ON e.course_id = c.course_id
GROUP BY c.course_name
HAVING AVG(e.marks) > 80;

-- 9. Students scoring above the overall average
SELECT s.full_name, e.marks
FROM students s
JOIN enrollments e ON e.student_id = s.student_id
WHERE e.marks > (SELECT AVG(marks) FROM enrollments);

-- 10. Update a student's department (example)
-- UPDATE students
-- SET department = 'Computer Science'
-- WHERE student_id = 102;

-- 11. Delete an enrollment (example)
-- DELETE FROM enrollments
-- WHERE enrollment_id = 1;

-- 12. Show students who are not enrolled in any course
SELECT s.student_id, s.full_name
FROM students s
WHERE NOT EXISTS (
    SELECT 1
    FROM enrollments e
    WHERE e.student_id = s.student_id
);
