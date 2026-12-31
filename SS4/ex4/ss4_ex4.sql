USE ss4_ex1;

SELECT * FROM ss4_ex1.students
WHERE student_email IS NULL;

SELECT * FROM ss4_ex1.students
WHERE student_email IS NOT NULL;

SELECT * FROM ss4_ex1.students
WHERE full_name LIKE 'Ng%';

SELECT * FROM ss4_ex1.students
WHERE NOT gender = 'Nam';