CREATE DATABASE IF NOT EXISTS session07;
USE session07;
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    full_name VARCHAR(100),
    birth_year INT,
    class VARCHAR(20),
    address VARCHAR(255)
);
INSERT INTO students
VALUES
    (1, 'Nguyen Lan', 2004, 'A01', 'Ha Noi'),
    (2, 'Tran Nam', 2003, 'A02', 'Thanh Hoa'),
    (3, 'Le Mai', 2005, 'A01', 'Da Nang'),
    (4, 'Pham Hoa', 2004, 'A03', 'Hai Phong'),
    (5, 'Hoang An', 2003, 'A02', 'Ha Noi');

CREATE VIEW v_student_basic AS
SELECT student_id, full_name, class
FROM students;
SELECT * FROM v_student_basic;