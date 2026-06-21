-- =========================
-- TẠO DATABASE
-- =========================
CREATE DATABASE course_management;
USE course_management;

-- =========================
-- YÊU CẦU 1 & 2: TẠO BẢNG
-- =========================

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    full_name VARCHAR(100),
    gender VARCHAR(10),
    age INT
);

CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100),
    tuition_fee DECIMAL(10,2)
);

CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    enroll_date DATE,
    score DECIMAL(5,2),
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

-- =========================
-- YÊU CẦU 3: INSERT DATA
-- =========================

-- students (10)
INSERT INTO students VALUES
(1,'Nguyen Van A','Male',20),
(2,'Tran Thi B','Female',21),
(3,'Le Van C','Male',22),
(4,'Pham Thi D','Female',20),
(5,'Hoang Van E','Male',23),
(6,'Nguyen Thi F','Female',21),
(7,'Do Van G','Male',24),
(8,'Le Thi H','Female',22),
(9,'Tran Van I','Male',20),
(10,'Pham Thi K','Female',23);

-- courses (5)
INSERT INTO courses VALUES
(1,'Java',3000000),
(2,'Python',2500000),
(3,'MySQL',2000000),
(4,'ReactJS',3500000),
(5,'Testing',1800000);

-- enrollments (15)
INSERT INTO enrollments VALUES
(1,1,1,'2025-01-01',8.5),
(2,1,2,'2025-01-05',7.0),
(3,2,1,'2025-01-02',9.0),
(4,3,3,'2025-01-03',6.5),
(5,4,2,'2025-01-04',8.0),
(6,5,4,'2025-01-06',7.5),
(7,6,5,'2025-01-07',9.5),
(8,7,1,'2025-01-08',5.5),
(9,8,3,'2025-01-09',6.0),
(10,9,2,'2025-01-10',8.2),
(11,10,4,'2025-01-11',7.8),
(12,2,3,'2025-01-12',8.7),
(13,3,2,'2025-01-13',7.2),
(14,4,5,'2025-01-14',6.8),
(15,5,1,'2025-01-15',9.1);

-- =========================
-- QUERY
-- =========================

-- Câu 1
SELECT * FROM students;

-- Câu 2
SELECT full_name AS "Student Name", age AS "Age"
FROM students;

-- Câu 3
UPDATE students
SET age = 25
WHERE student_id = 1;

-- Câu 4
DELETE FROM enrollments
WHERE enrollment_id = 15;

-- Câu 5
SELECT COUNT(*) AS total_students
FROM students;

-- Câu 6
SELECT 
    MAX(score) AS max_score,
    MIN(score) AS min_score,
    AVG(score) AS avg_score
FROM enrollments;

-- Câu 7
SELECT SUM(tuition_fee) AS total_tuition
FROM courses;

-- Câu 8
SELECT 
    c.course_name,
    COUNT(e.student_id) AS total_student
FROM courses c
LEFT JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_name;

-- Câu 9
SELECT 
    c.course_name,
    AVG(e.score) AS avg_score
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_name;

-- Câu 10
SELECT course_id
FROM enrollments
GROUP BY course_id
HAVING COUNT(student_id) > 2;

-- Câu 11
SELECT *
FROM enrollments
WHERE score = (SELECT MAX(score) FROM enrollments);

-- Câu 12
SELECT *
FROM enrollments
WHERE score = (SELECT MIN(score) FROM enrollments);

-- Câu 13
SELECT *
FROM enrollments
WHERE score > (SELECT AVG(score) FROM enrollments);

-- Câu 14
SELECT *
FROM courses
WHERE tuition_fee = (SELECT MAX(tuition_fee) FROM courses);

-- Câu 15
SELECT 
    s.full_name,
    c.course_name,
    e.score
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses c ON e.course_id = c.course_id;

-- Câu 16
SELECT 
    s.full_name,
    c.course_name,
    e.enroll_date
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses c ON e.course_id = c.course_id;

-- Câu 17
SELECT 
    c.course_name,
    COUNT(e.student_id) AS total_student
FROM courses c
LEFT JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_name;

-- Câu 18
SELECT 
    c.course_name,
    AVG(e.score) AS avg_score
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_name;

-- Câu 19
SELECT course_id
FROM enrollments
GROUP BY course_id
ORDER BY COUNT(student_id) DESC
LIMIT 1;

-- Câu 20
SELECT student_id
FROM enrollments
GROUP BY student_id
ORDER BY COUNT(course_id) DESC
LIMIT 1;

-- Câu 21
SELECT 
    s.full_name,
    c.course_name,
    e.score
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses c ON e.course_id = c.course_id
WHERE e.score > (
    SELECT AVG(score)
    FROM enrollments e2
    WHERE e2.course_id = e.course_id
);