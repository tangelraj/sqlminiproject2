-- Departments
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    name VARCHAR(100)
);

-- Students
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    name VARCHAR(100),
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

-- Courses
CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    code VARCHAR(10),     -- e.g., 'CS101'
    name VARCHAR(100),
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

-- Enrollments
CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    grade DECIMAL(5,2),     -- NULL if dropped/withdrawn
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);
SELECT c.name AS course_name, COUNT(e.enrollment_id) AS total_enrolled
FROM courses c
LEFT JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.name;
SELECT course_name, dropout_count
FROM (
    SELECT c.name AS course_name,
           COUNT(*) AS dropout_count
    FROM courses c
    JOIN enrollments e ON c.course_id = e.course_id
    WHERE e.grade IS NULL
    GROUP BY c.name
) AS dropouts
ORDER BY dropout_count DESC
LIMIT 1;
SELECT s.student_id, s.name
FROM students s
LEFT JOIN enrollments e ON s.student_id = e.student_id
WHERE e.enrollment_id IS NULL;
SELECT s.name AS student_name, c.name AS course_name, e.grade,
       CASE
           WHEN e.grade >= 50 THEN 'Pass'
           WHEN e.grade < 50 THEN 'Fail'
           ELSE 'Dropped'
       END AS status
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses c ON e.course_id = c.course_id;
SELECT * 
FROM courses
WHERE code IN ('CS101', 'CS102', 'MA201');
-- Students who passed 'Python'
SELECT student_id
FROM enrollments e
JOIN courses c ON e.course_id = c.course_id
WHERE c.name = 'Python' AND e.grade >= 50

INTERSECT

-- Students who passed 'SQL'
SELECT student_id
FROM enrollments e
JOIN courses c ON e.course_id = c.course_id
WHERE c.name = 'SQL' AND e.grade >= 50;
SELECT student_id
FROM enrollments e1
JOIN courses c1 ON e1.course_id = c1.course_id
WHERE c1.name = 'Python' AND e1.grade >= 50
  AND student_id IN (
      SELECT e2.student_id
      FROM enrollments e2
      JOIN courses c2 ON e2.course_id = c2.course_id
      WHERE c2.name = 'SQL' AND e2.grade >= 50
  );
