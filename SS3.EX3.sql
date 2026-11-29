CREATE TABLE Orders(
order_id INT PRIMARY KEY,
order_date DATE NOT NULL,
order_status VARCHAR(100) NOT NULL
);

CREATE TABLE Products(
product_id INT PRIMARY KEY,
product_name VARCHAR(100) NOT NULL,
price INT NOT NULL
);

CREATE TABLE Order_items(
order_id INT,
product_id INT,
quantity INT,
PRIMARY KEY (order_id, product_id),
FOREIGN KEY (order_id) REFERENCES orders(order_id),
FOREIGN KEY (product_id) REFERENCES products(product_id)
);

