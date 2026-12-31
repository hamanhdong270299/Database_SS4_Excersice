CREATE DATABASE ss4_ex6;
USE ss4_ex6;

CREATE TABLE products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price DECIMAL(12,2) NOT NULL,
    quantity INT UNSIGNED NOT NULL DEFAULT 0
);

INSERT INTO products (product_name, category, price, quantity) VALUES
('MacBook Air M3', 'Laptop', 25000000, 15),
('Dell XPS 13', 'Laptop', 28000000, 8),
('ASUS Vivobook 15', 'Laptop', 15000000, 20),
('iPhone 16 Pro', 'Phone', 27000000, 12),
('Samsung Galaxy S24', 'Phone', 18000000, 10),
('iPad Air', 'Tablet', 16000000, 5),
('Logitech G502', 'Mouse', 1200000, 30),
('Keychron K8', 'Keyboard', 1800000, 0),
('Sony WH-1000XM5', 'Headphone', 7500000, 7),
('LG UltraGear 27', 'Monitor', 6500000, 0);

SELECT * FROM products WHERE price BETWEEN 5000000 AND 15000000;

SELECT * FROM products WHERE category IN ('Laptop', 'Tablet');

SELECT * FROM products WHERE product_name LIKE 'Sam%';

SELECT * FROM products WHERE NOT category = 'Phone';

SET SQL_SAFE_UPDATES = 0;
UPDATE products SET price = price - price * 0.05 WHERE category = 'Laptop';
SET SQL_SAFE_UPDATES = 1;
SELECT * FROM products;

SET SQL_SAFE_UPDATES = 0;
DELETE FROM products WHERE quantity = 0;
SET SQL_SAFE_UPDATES = 1;
SELECT * FROM products;