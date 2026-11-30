CREATE DATABASE IF NOT EXISTS student_management;
USE student_management;

CREATE TABLE IF NOT EXISTS students (
student_id INT PRIMARY KEY,
student_name VARCHAR(100) NOT NULL,
birthdate DATE,
gender VARCHAR(100) NOT NULL,
email VARCHAR(100)
);

INSERT INTO students(student_id,student_name,birthdate,gender,email)
VALUES
(1, 'Nguyen Van An', '2000-01-15', 'Nam', 'an@gmail.com'),
(2, 'Tran Thi Mai', '2001-03-20', 'Nu', 'mai@gmail.com'),
(3, 'Le Van Minh', '2000-05-12', 'Nam', 'minh@gmail.com'),
(4, 'Pham Thi Lan', '2002-08-25', 'Nu', NULL),
(5, 'Hoang Van Nam', '2001-09-10', 'Nam', 'nam@gmail.com');

SELECT student_id,student_name,email FROM students;

UPDATE students
SET email = 'lan@gmail.com'
WHERE student_id = 4 AND email IS NULL;
SELECT * FROM students;

UPDATE students
SET gender = 'Khac'
WHERE student_id = 5;
SELECT * FROM students;

DELETE FROM students
WHERE student_id=3;
SELECT * FROM students;

SELECT * FROM students 
WHERE YEAR(birthdate) BETWEEN 2003 AND 2005;

SELECT * FROM students
WHERE gender = 'Nam' OR gender = 'Nu';

SELECT * FROM students
WHERE student_id IN (1, 4, 5);

SELECT student_id, student_name, birthdate
FROM students;
