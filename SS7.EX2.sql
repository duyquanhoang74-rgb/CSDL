USE session07;
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100)
);
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    order_date DATE,
    customer_id INT,
    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
);
INSERT INTO customers
VALUES
    (1, 'Nguyen Lan'),
    (2, 'Tran Nam'),
    (3, 'Le Mai');

INSERT INTO orders
VALUES
    (101, '2026-12-01', 1),
    (102, '2026-12-02', 2),
    (103, '2026-12-03', 1),
    (104, '2026-12-04', 3);

CREATE VIEW v_order_info AS
SELECT o.order_id,
       o.order_date,
       c.customer_name
FROM orders AS o
JOIN customers AS c
ON o.customer_id = c.customer_id;
SELECT * FROM v_order_info;