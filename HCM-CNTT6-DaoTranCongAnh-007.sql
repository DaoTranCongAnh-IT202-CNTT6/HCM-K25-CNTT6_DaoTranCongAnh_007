CREATE DATABASE shoppee_dtb;
USE shoppee_dtb;
-- TẠO BẢNG 
CREATE TABLE Customers(
customer_id VARCHAR(5) PRIMARY KEY,
full_name VARCHAR(100) NOT NULL,
email VARCHAR(100) NOT NULL UNIQUE,
phone VARCHAR(15) UNIQUE
);

CREATE TABLE Brands(
brand_id VARCHAR(5) PRIMARY KEY,
brand_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Products(
Product_id VARCHAR(5) PRIMARY KEY,
product_name VARCHAR(100) NOT NULL UNIQUE,
brand_id VARCHAR(5),
price DECIMAL(10,2) NOT NULL ,
stock INT NOT NULL,
FOREIGN KEY (brand_id) REFERENCES Brands(brand_id)
);

CREATE TABLE Orders(
order_id INT PRIMARY KEY AUTO_INCREMENT,
customer_id VARCHAR(5) NOT NULL,
product_id VARCHAR(5) NOT NULL,
`status` VARCHAR(20) NOT NULL DEFAULT('Pending'),
order_date DATE NOT NULL 
);
-- THÊM DỮ LIỆU VÀO 4 BẢNG
INSERT INTO customers VALUES
('C01', 'Nguyễn Văn An' , 'an.nv@gamil.com' , '0911111111'),
('C02', 'Nguyễn Thị Mai', 'mai.nt@gamil.com', '0922222222'),
('C03', 'Trần Quang Hải', 'hai.nq@gamil.com', '0933333333'),
('C04', 'Phạm Bảo Ngọc' , 'ngoc.pb@gamil.com' , '0944444444'),
('C05', 'Vũ Đức Nam' , 'dam.vd@gamil.com' , '0955555555');

INSERT INTO brands VALUES
('B01', 'Apple'),
('B02', 'Samsung'),
('B03', 'Sony'),
('B04', 'Dell');

INSERT INTO products VALUES
('P01', 'iPhone 15 Pro Max', 'B01', 30000000.00, 10),
('P02', 'MacBook Pro M3', 'B01', 45000000.00, 5),
('P03', 'Galaxy S24 Ultra', 'B02', 25000000.00, 20),
('P04', 'PlayStation 5', 'B03', 15000000.00, 8),
('P05', 'Dell XPS 15', 'B04', 35000000.00, 15);

INSERT INTO orders VALUES
(1, 'C01', 'P01', 'Pending', '2025-10-01'),
(2, 'C02', 'P03', 'Completed', '2025-10-02'),
(3, 'C03', 'P02', 'Completed', '2025-10-03'),
(4, 'C04', 'P05', 'Cancelled', '2025-10-04'),
(5, 'C05', 'P01', 'Pending', '2025-10-05');
-- CÂU 3
UPDATE products SET stock = stock + 10 
WHERE product_name = 'Dell XPS 15';

UPDATE products SET price = price * 1.05
WHERE product_name = 'Dell XPS 15';
-- CÂU 4
UPDATE customers SET phone = '0999999999'
WHERE customer_id = 'C03';
-- CÂU 5
DELETE FROM orders
WHERE status = 'Completed' AND order_date < '2025-10-03';
-- CÂU 6
SELECT Product_id, product_name, price 
FROM products
WHERE (price > 15000000 AND price < 30000000) AND stock > 0;
-- CÂU 7
SELECT full_name, email 
FROM customers
WHERE full_name LIKE 'Nguyễn%';
-- CÂU 8
SELECT order_id, customer_id, order_date
FROM orders
ORDER BY order_date DESC;
-- CÂU 9
SELECT product_name, price
FROM products
ORDER BY price DESC
LIMIT 3;
-- CÂU 10
SELECT product_name, stock
FROM products
LIMIT 2 OFFSET 0;

SELECT product_name, stock
FROM products
LIMIT 2 OFFSET 2;

SELECT product_name, stock
FROM products
LIMIT 2 OFFSET 4;
-- CÂU 11
SELECT o.order_id, c.full_name, p.product_name, o.order_date
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id
INNER JOIN products p ON o.product_id = p.product_id
WHERE status = 'Pending';
-- CÂU 12
SELECT b.brand_name, p.product_name
FROM brands b
LEFT JOIN products p ON b.brand_id = p.brand_id;
-- CÂU 13
SELECT `status`, COUNT(order_id) AS total_orders
FROM orders
GROUP BY status;
-- CÂU 14
SELECT c.full_name,COUNT( o.customer_id ) AS total_counts
FROM orders o
INNER JOIN customers c ON c.customer_id = o.customer_id
GROUP BY c.full_name
HAVING COUNT( o.customer_id ) >= 2;
-- CÂU 15 
SELECT Product_id, product_name, price
FROM products
WHERE price < (SELECT AVG(price) FROM products);

