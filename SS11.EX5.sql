CREATE DATABASE IF NOT EXISTS session11;
USE session11;
CREATE TABLE IF NOT EXISTS products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100),
    price DECIMAL(10, 2),
    stock INT
) ENGINE = InnoDB;
CREATE TABLE IF NOT EXISTS orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    product_id INT,
    quantity INT,
    total_price DECIMAL(10, 2),
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (product_id) REFERENCES products(id)
) ENGINE = InnoDB;
INSERT INTO products (product_name, price, stock)
VALUES ('Laptop Gaming', 20000000, 10);

SELECT * FROM products;
DROP PROCEDURE IF EXISTS place_order;

DELIMITER //

CREATE PROCEDURE place_order(
    IN p_product_id INT,
    IN p_quantity INT
)
BEGIN
    DECLARE v_stock INT;
    DECLARE v_price DECIMAL(10, 2);

    -- Xu ly loi SQL
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 'Đặt hàng thất bại: Có lỗi SQL!' AS message;
    END;

    START TRANSACTION;

    -- Lay so luong ton kho va gia san pham
    SELECT stock, price
    INTO v_stock, v_price
    FROM products
    WHERE id = p_product_id
    FOR UPDATE;

    -- Kiem tra dieu kien
    IF p_quantity IS NULL OR p_quantity <= 0 THEN

        ROLLBACK;
        SELECT 'Số lượng mua không hợp lệ!' AS message;

    ELSEIF v_stock IS NULL THEN

        ROLLBACK;
        SELECT 'Sản phẩm không tồn tại hoặc tồn kho chưa xác định!' AS message;

    ELSEIF v_stock >= p_quantity THEN

        -- Tru so luong ton kho
        UPDATE products
        SET stock = stock - p_quantity
        WHERE id = p_product_id;

        -- Tao don hang
        INSERT INTO orders (
            product_id,
            quantity,
            total_price
        )
        VALUES (
            p_product_id,
            p_quantity,
            v_price * p_quantity
        );

        COMMIT;

        SELECT 'Đặt hàng thành công!' AS message;

    ELSE

        ROLLBACK;

        SELECT 'Đặt hàng thất bại: Kho không đủ hàng!' AS message;

    END IF;
END //

DELIMITER ;
