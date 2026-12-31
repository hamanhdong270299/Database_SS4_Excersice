USE ss4_ex2;

SELECT * FROM ss4_ex2.students
WHERE YEAR(birth_date) BETWEEN 2003 AND 2005;

SELECT * FROM ss4_ex2.students
WHERE gender IN  ('Nam', 'Nữ');

SELECT student_id, full_name, birth_date FROM ss4_ex2.students
WHERE student_id IN ('SV001', 'SV004', 'SV005');