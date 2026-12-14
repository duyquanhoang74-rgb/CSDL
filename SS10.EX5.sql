CREATE DATABASE IF NOT EXISTS session10;
USE session10;
CREATE TABLE IF NOT EXISTS orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100),
    total_amount DECIMAL(10, 2),
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50)
);
CREATE TABLE IF NOT EXISTS order_logs (
    log_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    old_status VARCHAR(50),
    new_status VARCHAR(50),
    log_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (order_id) REFERENCES orders(id)
);
DROP TRIGGER IF EXISTS after_order_status_update;

DELIMITER //

CREATE TRIGGER after_order_status_update
AFTER UPDATE ON orders
FOR EACH ROW
BEGIN
    IF OLD.status <> NEW.status THEN
        INSERT INTO order_logs (
            order_id,
            old_status,
            new_status
        )
        VALUES (
            NEW.id,
            OLD.status,
            NEW.status
        );
    END IF;
END //

DELIMITER ;
INSERT INTO orders (
    customer_name,
    total_amount,
    status
)
VALUES (
    'Nguyen Van An',
    500000,
    'Pending'
);

SET @order_id = LAST_INSERT_ID();
SELECT * FROM orders;
UPDATE orders
SET status = 'Shipping'
WHERE id = @order_id;
SELECT * FROM order_logs;
UPDATE orders
SET customer_name = 'Tran Van An'
WHERE id = @order_id;
SELECT * FROM orders;

SELECT * FROM order_logs;
