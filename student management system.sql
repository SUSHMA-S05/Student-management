CREATE database studentmanagement;
use studentmanagement;
CREATE TABLE students (
  student_id   INT PRIMARY KEY AUTO_INCREMENT,
  name         VARCHAR(255) NOT NULL,
  age          INT,
  department   VARCHAR(100)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
CREATE TABLE courses (
  course_id    INT PRIMARY KEY AUTO_INCREMENT,
  course_name  VARCHAR(255) NOT NULL,
  credits      INT NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
CREATE TABLE enrollments (
  student_id   INT NOT NULL,
  course_id    INT NOT NULL,
  grade        CHAR(2),
  PRIMARY KEY (student_id, course_id),
  CONSTRAINT fk_enroll_student FOREIGN KEY (student_id) REFERENCES students(student_id) ON DELETE CASCADE,
  CONSTRAINT fk_enroll_course  FOREIGN KEY (course_id)  REFERENCES courses(course_id)  ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
INSERT INTO students (name, age, department) VALUES
('Alice', 20, 'Computer Science'),
('Bob', 22, 'Electronics'),
('Charlie', 21, 'Mechanical'),
('Diana', 20, 'Computer Science'),
('Ethan', 23, 'Civil');
INSERT INTO courses (course_name, credits) VALUES
('Database Systems', 3),
('Operating Systems', 4),
('Networks', 3),
('Data Structures', 4);
INSERT INTO enrollments (student_id, course_id, grade) VALUES
(1, 1, 'A'),  -- Alice - Database Systems
(1, 2, 'B'),  -- Alice - Operating Systems
(2, 1, 'B'),  -- Bob - Database Systems
(3, 3, 'A'),  -- Charlie - Networks
(4, 1, 'C'),  -- Diana - Database Systems
(4, 3, 'B'),  -- Diana - Networks
(5, 4, 'B');  -- Ethan - Data Structures
SELECT * FROM students ORDER BY student_id;
SELECT * FROM courses ORDER BY course_id;
SELECT s.student_id, s.name AS student_name, c.course_name, e.grade
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN courses c ON e.course_id = c.course_id
ORDER BY s.student_id, c.course_id;
SELECT s.student_id, s.name
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN courses c ON e.course_id = c.course_id
WHERE c.course_name = 'Database Systems';
SELECT department, COUNT(*) AS total_students
FROM students
GROUP BY department
ORDER BY total_students DESC;
SELECT DISTINCT s.student_id, s.name, c.course_name
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN courses c ON e.course_id = c.course_id
WHERE e.grade = 'A'
ORDER BY s.name;
SELECT s.student_id, s.name
FROM students s
LEFT JOIN enrollments e ON s.student_id = e.student_id
WHERE e.student_id IS NULL;
SELECT c.course_id, c.course_name, COUNT(e.student_id) AS students_enrolled
FROM courses c
LEFT JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name
ORDER BY students_enrolled DESC;
INSERT INTO students (name, age, department) VALUES ('Fatima', 19, 'Computer Science');
SET @new_student_id = LAST_INSERT_ID();
INSERT INTO enrollments (student_id, course_id, grade) VALUES (@new_student_id, 2, 'A');
SELECT s.name, c.course_name, e.grade
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN courses c ON e.course_id = c.course_id
WHERE s.name = 'Fatima';
CREATE OR REPLACE VIEW student_course_view AS
SELECT s.student_id, s.name AS student_name, s.department, c.course_id, c.course_name, e.grade
FROM students s
LEFT JOIN enrollments e ON s.student_id = e.student_id
LEFT JOIN courses c ON e.course_id = c.course_id;
SELECT * FROM student_course_view ORDER BY student_id, course_id;
