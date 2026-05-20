-- ==========================================
-- 1. KHỞI TẠO DATABASE & CẤU TRÚC BẢNG
-- ==========================================
CREATE DATABASE IF NOT EXISTS TechEdu_DB;
USE TechEdu_DB;

-- Bảng Học viên
CREATE TABLE IF NOT EXISTS Students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    balance DECIMAL(10, 2) DEFAULT 0,
    status VARCHAR(20) DEFAULT 'Active'
);

-- Bảng Khóa học
CREATE TABLE IF NOT EXISTS Courses (
    course_id VARCHAR(10) PRIMARY KEY,
    course_name VARCHAR(150) NOT NULL,
    fee DECIMAL(10, 2) CHECK (fee >= 0)
);

-- Bảng Đăng ký học
CREATE TABLE IF NOT EXISTS Enrollments (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT,
    course_id VARCHAR(10),
    grade DECIMAL(4, 2) CHECK (grade >= 0 AND grade <= 10),
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

-- ==========================================
-- 2. CHÈN DỮ LIỆU MẪU (DML)
-- ==========================================

-- Dữ liệu Học viên
-- Cố tình để Phạm Thị D không đăng ký môn nào (Phục vụ câu 14)
INSERT INTO Students (full_name, email, balance) VALUES 
('Nguyễn Văn A', 'vana@gmail.com', 1500000),
('Lê Thị B', 'lethib@gmail.com', 500000),
('Trần Văn C', 'tranc@gmail.com', 0),
('Phạm Thị D', 'phamd@gmail.com', 2000000),
('Hoàng Văn E', 'hoange@gmail.com', 100000);

-- Dữ liệu Khóa học
-- Cố tình để PY01 không có học viên đăng ký (Phục vụ câu 11)
INSERT INTO Courses (course_id, course_name, fee) VALUES 
('SQL01', 'Lập trình Cơ sở dữ liệu với MySQL', 1200000),
('WEB01', 'Lập trình Frontend với ReactJS', 2000000),
('PY01', 'Khoa học dữ liệu với Python', 2500000),
('JAVA01', 'Lập trình Backend Java Spring', 2200000);

-- Dữ liệu Đăng ký học (Enrollments)
-- Bao gồm các mức điểm khác nhau và có giá trị NULL (Phục vụ câu 9, câu 12, câu 13)
INSERT INTO Enrollments (student_id, course_id, grade) VALUES 
(1, 'SQL01', 7.5),     -- A học SQL được 7.5
(2, 'SQL01', 9.0),     -- B học SQL được 9.0 (Cao nhất môn SQL)
(3, 'SQL01', 5.0),     -- C học SQL được 5.0
(5, 'SQL01', 1.5),     -- E học SQL được 1.5 (Sẽ bị xóa ở Câu 6)
(1, 'WEB01', 8.0),     -- A học thêm Web
(2, 'WEB01', NULL),    -- B học Web nhưng chưa thi (grade là NULL)
(3, 'JAVA01', 6.5);    -- C học Java

ALTER TABLE students 
ADD status VARCHAR(20) DEFAULT 'active';

INSERT INTO courses (course_id, course_name, fee) VALUE ('HTML&CSS','Lập trình với html và css', 1400000); 
	
INSERT INTO students (full_name, email, balance, status) 
VALUES 
	('Nguyen Van A', 'a@gmail.com', '1900000', 'active'),
    ('Nguyen Van B', 'b@gmail.com', '1200000', 'active'),
    ('Nguyen Van C', 'c@gmail.com', '1500000', 'active');
    
UPDATE enrollments 
SET grade = 8.5 
WHERE student_id = 1 AND course_id = 'SQL01';

SET SQL_SAFE_UPDATES = 0; 

DELETE FROM enrollments
WHERE grade < 2.0; --  nếu không có where thì sẽ xóa hết bảng nên phải lưu ý

SELECT full_name, email
FROM students
ORDER BY full_name ASC;

SELECT *
FROM students
LIMIT 10 OFFSET 20;

SELECT student_id, course_id, grade,
CASE 
	WHEN grade IS NULL THEN 'chua thi' 
	WHEN grade >= 8 THEN 'gioi'
	WHEN grade >= 6 THEN 'kha' 
    ELSE 'trung binh' 
    END AS XepLoai
FROM enrollments;

SELECT s.full_name, c.course_name, e.grade
FROM enrollments e
JOIN courses c 
ON e.course_id = c.course_id
JOIN students s 
ON s.student_id = e.student_id;

SELECT c.course_name, COUNT(s.student_id) AS sohocsinh
FROM enrollments e
JOIN students s
ON e.student_id = s.student_id
LEFT JOIN courses c 
ON c.course_id = e.course_id
GROUP BY c.course_id;

SELECT c.course_name, AVG(e.grade) AS diem_trung_binh
FROM enrollments e
JOIN students s
ON e.student_id = s.student_id
LEFT JOIN courses c 
ON c.course_id = e.course_id
GROUP BY c.course_id
HAVING diem_trung_binh > 7.0;


	
