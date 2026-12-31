CREATE DATABASE ss4_ex2;
USE ss4_ex2;

CREATE TABLE students (
student_id VARCHAR(10) PRIMARY KEY,
full_name VARCHAR(100) NOT NULL,
birth_date DATE NOT NULL,
gender VARCHAR(10) NOT NULL,
student_email VARCHAR(255) UNIQUE
);

INSERT INTO students VALUES 
('SV001', 'Hà Mạnh Đông', '1999-02-27', 'Nam', 'hamanhdong270299@gmail,com'), 
('SV002', 'Trịnh Thị Nhung', '2003-09-17', 'Nữ', NULL), 
('SV003', 'Hà Mạnh Giang', '2007-11-07', 'Nam', 'hamanhgiang@gmail,com'),
('SV004', 'Trịnh Mạnh Rông', '1999-02-17', 'Nam', 'hamanhrong170299@gmail,com'),
('SV005', 'Hà Trịnh Mẫn Nhi', '2027-09-7', 'Nam', 'hatrinhmanhi@gmail,com');

UPDATE students SET student_email = 'nhung@gmail.com' WHERE student_id = 'SV002';
SELECT * FROM ss4_ex2.students;

UPDATE students SET gender = 'Nữ' WHERE student_id = 'SV005';
SELECT * FROM ss4_ex2.students;

DELETE FROM students WHERE student_id = 'SV003';
SELECT * FROM ss4_ex2.students;
