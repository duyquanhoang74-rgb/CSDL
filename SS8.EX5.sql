CREATE DATABASE IF NOT EXISTS company;
USE company;

CREATE TABLE IF NOT EXISTS employees(
employee_id INT PRIMARY KEY AUTO_INCREMENT,
full_name VARCHAR(100),
salary DECIMAL(15,2),
department VARCHAR(100)
);

INSERT INTO employees (full_name, salary, department)
VALUES
    ('Nguyen Van An', 18000000, 'IT'),
    ('Tran Thi Lan', 10000000, 'HR'),
    ('Le Van Nam', 6000000, 'Sales');

DROP PROCEDURE IF EXISTS sp_check_employee_income;

DELIMITER //

CREATE PROCEDURE sp_check_employee_income(
    IN p_name VARCHAR(100),
    IN p_salary DECIMAL(15, 2)
)
BEGIN
    DECLARE income_level VARCHAR(50);

    IF p_salary >= 15000000 THEN
        SET income_level = 'Thu nhập cao';

    ELSEIF p_salary >= 8000000 THEN
        SET income_level = 'Thu nhập trung bình';

    ELSE
        SET income_level = 'Thu nhập thấp';

    END IF;

    SELECT p_name AS employee_name,
           income_level AS income_level;
END //

DELIMITER ;

CALL sp_check_employee_income('Nguyen Van An', 18000000);
CALL sp_check_employee_income('Tran Thi Lan', 10000000);
CALL sp_check_employee_income('Le Van Nam', 6000000);