-- Students table
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100)
);

-- Courses table
CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    name VARCHAR(100),
    instructor VARCHAR(100)
);

-- Enrollments table
CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

-- Grades table
CREATE TABLE grades (
    grade_id INT PRIMARY KEY,
    enrollment_id INT,
    marks INT,
    FOREIGN KEY (enrollment_id) REFERENCES enrollments(enrollment_id)
);
SELECT s.student_id, s.name, c.name AS course_name
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN courses c ON e.course_id = c.course_id
WHERE c.name = 'Python Programming';
SELECT s.name AS student_name, c.name AS course_name, g.marks
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN courses c ON e.course_id = c.course_id
JOIN grades g ON e.enrollment_id = g.enrollment_id;
SELECT s.name AS student_name, c.name AS course_name, g.marks,
       CASE 
           WHEN g.marks >= 85 THEN 'A'
           WHEN g.marks >= 70 THEN 'B'
           ELSE 'C'
       END AS grade_category
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN courses c ON e.course_id = c.course_id
JOIN grades g ON e.enrollment_id = g.enrollment_id;
SELECT c.name AS course_name, AVG(g.marks) AS average_marks
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
JOIN grades g ON e.enrollment_id = g.enrollment_id
GROUP BY c.name;
SELECT c.name AS course_name, COUNT(e.student_id) AS total_students
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.name
HAVING COUNT(e.student_id) > 50;
SELECT s.name, c.name AS course_name
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN courses c ON e.course_id = c.course_id
WHERE c.name IN ('Data Science', 'Machine Learning');
SELECT s.name AS top_student, c.name AS course_name, g.marks
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN courses c ON e.course_id = c.course_id
JOIN grades g ON e.enrollment_id = g.enrollment_id
WHERE g.marks = (
    SELECT MAX(g2.marks)
    FROM enrollments e2
    JOIN grades g2 ON e2.enrollment_id = g2.enrollment_id
    WHERE e2.course_id = c.course_id
);
