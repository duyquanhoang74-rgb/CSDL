CREATE DATABASE IF NOT EXISTS employees_management;
USE employees_management;

CREATE TABLE IF NOT EXISTS employees (
emp_id INT PRIMARY KEY,
full_name VARCHAR(100) NOT NULL,
birth_year YEAR,
department VARCHAR(100),
salary DECIMAL(15,2),
phone VARCHAR(15)
);

INSERT INTO employees
(emp_id, full_name, birth_year, department, salary, phone)
VALUES
(1, 'Nguyen Van Anh', 2000, 'IT', 15000000, '0900000001'),
(2, 'Tran Thi Mai', 2001, 'HR', 12000000, '0900000002'),
(3, 'Le Ngoc Anh', 2002, 'IT', 18000000, NULL),
(4, 'Pham Van Nam', 1999, 'Sales', 4500000, '0900000004'),
(5, 'Hoang Thi Lan', 2000, 'HR', 10000000, '0900000005'),
(6, 'Do Minh Anh', 1998, 'IT', 25000000, '0900000006'),
(7, 'Bui Van Hung', 2001, 'Marketing', 8000000, '0900000007'),
(8, 'Vu Thi Hoa', 2002, 'Sales', 4000000, '0900000008'),
(9, 'Dang Van Minh', 1997, 'IT', 20000000, '0900000009'),
(10, 'Ngo Thi Linh', 2003, 'HR', 9000000, '0900000010');

SELECT * FROM employees;

-- Yêu cầu 1: Hiển thị nhân viên có mức lương từ 10 triệu đến 20 triệu
SELECT * FROM employees
WHERE salary BETWEEN 10000000 AND 20000000;

-- Yêu cầu 2: Hiển thị nhân viên thuộc phòng IT hoặc HR
SELECT * FROM employees
WHERE department IN ('IT', 'HR');

-- Yêu cầu 3: Hiển thị nhân viên có họ tên chứa chữ Anh
SELECT * FROM employees
WHERE full_name LIKE '%Anh%'; 

-- Yêu cầu 4: Hiển thị nhân viên chưa có số điện thoại
SELECT * FROM employees
WHERE phone IS NULL;
SET SQL_SAFE_UPDATES = 0;
-- Yêu cầu 5: Tăng lương thêm 10% cho nhân viên phòng IT
UPDATE employees
SET salary = salary * 1.1
WHERE department = 'IT';
SELECT * FROM employees;

-- Yêu cầu 6: Cập nhật số điện thoại cho nhân viên chưa có số điện thoại
UPDATE employees
SET phone = '0900000003'
WHERE phone IS NULL;
SELECT * FROM employees;

-- Yêu cầu 7: Xóa nhân viên có mức lương thấp hơn 5 triệu
DELETE FROM employees
WHERE salary < 5000000;

SELECT * FROM employees;

SET SQL_SAFE_UPDATES = 1;