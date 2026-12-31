CREATE DATABASE ss4_ex1;
USE ss4_ex1;

CREATE TABLE students (
student_id INT AUTO_INCREMENT PRIMARY KEY,
full_name VARCHAR(100) NOT NULL,
birth_date DATE NOT NULL,
gender VARCHAR(10) NOT NULL,
student_email VARCHAR(255) UNIQUE
);

INSERT INTO students VALUES
(1, 'Hà Mạnh Đông', '1999-02-27', 'Nam', 'hamanhdong270299@gmail,com'), 
(2, 'Trịnh Thị Nhung', '2003-09-17', 'Nữ', NULL),
(3, 'Hà Mạnh Giang', '2007-11-07', 'Nam', 'hamanhgiang@gmail,com'),
(4, 'Trịnh Mạnh Rông', '1999-02-17', 'Nam', 'hamanhrong170299@gmail,com'),
(5, 'Hà Trịnh Mẫn Nhi', '2027-09-7', 'Nam', 'hatrinhmanhi@gmail,com');

SELECT student_id, full_name, student_email FROM ss4_ex1.students;
