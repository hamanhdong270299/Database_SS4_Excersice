CREATE DATABASE ss4_ex5;
USE ss4_ex5;

CREATE TABLE employees (
    emp_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    birth_year YEAR NOT NULL,
    department VARCHAR(50) NOT NULL,
    salary DECIMAL(12,2) NOT NULL,
    phone VARCHAR(15)
);

INSERT INTO employees (full_name, birth_year, department, salary, phone)
VALUES
('Nguyễn Văn An', 1998, 'IT', 18000000, '0900000001'),
('Trần Thị Mai', 2001, 'HR', 12000000, NULL),
('Lê Hoàng Nam', 1995, 'Sales', 22000000, '0900000003'),
('Phạm Minh Tuấn', 2003, 'IT', 15000000, '0900000004'),
('Nguyễn Thị Linh', 2000, 'Marketing', 14000000, NULL),
('Đỗ Văn Hùng', 1992, 'Accounting', 25000000, '0900000006'),
('Hoàng Thu Hà', 2004, 'HR', 9000000, '0900000007'),
('Ngô Minh Đức', 1999, 'IT', 30000000, NULL),
('Bùi Thị Hương', 1997, 'Sales', 16000000, '0900000009'),
('Vũ Quang Huy', 2002, 'Marketing', 11000000, '0900000010'),
('Đặng Minh Anh', 2005, 'IT', 8000000, NULL),
('Trịnh Văn Long', 1990, 'Accounting', 28000000, '0900000012'),
('Nguyễn Hải Yến', 2003, 'Sales', 15000000, '0900000013'),
('Phan Thanh Tùng', 1996, 'Marketing', 20000000, NULL),
('Lý Thị Phương', 2001, 'HR', 12000000, '0900000015');

SELECT * FROM employees
WHERE salary BETWEEN 10000000 AND 20000000;

SELECT * FROM employees
WHERE department IN ('IT', 'HR');

SELECT * FROM employees
WHERE full_name LIKE '%Anh%';

SELECT * FROM employees
WHERE phone IS NULL;

SELECT * FROM employees;
SET SQL_SAFE_UPDATES = 0;
UPDATE employees SET salary = salary + salary * 0.1  WHERE department = 'IT';
SET SQL_SAFE_UPDATES = 1;

SELECT * FROM employees;
SET SQL_SAFE_UPDATES = 0;
UPDATE employees SET phone = '09123456789' WHERE phone IS NULL;
SET SQL_SAFE_UPDATES = 1;

SELECT * FROM employees;
SET SQL_SAFE_UPDATES = 0;
DELETE FROM employees WHERE salary < 5000000;
SET SQL_SAFE_UPDATES = 1;
