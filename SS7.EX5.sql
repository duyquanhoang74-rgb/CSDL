USE session07;

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    full_name VARCHAR(100),
    department VARCHAR(100),
    salary DECIMAL(12,2),
    identity_number VARCHAR(20)
);
INSERT INTO employees
VALUES
    (1, 'Lan', 'IT', 15000000, '001234'),
    (2, 'Nam', 'HR', 12000000, '002345'),
    (3, 'Mai', 'Sales', 13000000, '003456');

CREATE VIEW v_employee_public AS
SELECT employee_id, full_name, department
FROM employees;
SELECT * FROM v_employee_public;