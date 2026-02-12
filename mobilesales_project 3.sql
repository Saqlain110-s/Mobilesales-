CREATE DATABASE mobile_shop;
USE mobile_shop;

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    cost_price DECIMAL(10)
);

INSERT INTO products (product_id, product_name, cost_price)
VALUES
(1, 'Laptop', 500.00),
(2, 'Smartphone', 200.00),
(3, 'Headphones', 30.00),
(4, 'Keyboard', 20.00),
(5, 'Mouse', 15.00),
(6, 'Tablet', 300.00),
(7, 'Monitor', 150.00),
(8, 'Printer', 120.00),
(9, 'USB Cable', 5.00),
(10, 'Power Bank', 18.00);

SELECT * FROM products;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    signup_date DATE
);

INSERT INTO customers (customer_id, customer_name, signup_date) 
VALUES
(1, 'Ali Khan', '2023-01-15'),
(2, 'Sara Ahmed', '2023-03-10'),
(3, 'Usman Malik', '2023-05-05'),
(4, 'Ayesha Tariq', '2023-02-20'),
(5, 'Bilal Shah', '2023-04-12'),
(6, 'Hassan Raza', '2023-06-01'),
(7, 'Fatima Noor', '2023-06-05'),
(8, 'Zain Abbas', '2023-06-10'),
(9, 'Maryam Iqbal', '2023-06-15'),
(10, 'Ahmad Ali', '2023-06-20');

SELECT * FROM customers;

CREATE TABLE sales (
    sale_id INT PRIMARY KEY,
    product_id INT,
    customer_id INT,
    quantity INT,
    unit_price DECIMAL(10),
    sale_date DATE,
    FOREIGN KEY (product_id) REFERENCES products(product_id),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

INSERT INTO sales (sale_id, product_id, customer_id, quantity, unit_price, sale_date) 
VALUES
(1, 1, 1, 1, 700.00, '2023-06-01'),
(2, 2, 2, 2, 250.00, '2023-06-05'),
(3, 3, 3, 3, 50.00, '2023-06-07'),
(4, 4, 1, 1, 35.00, '2023-06-10'),
(5, 5, 4, 2, 25.00, '2023-06-12'),
(6, 1, 5, 1, 700.00, '2023-06-15'),
(7, 2, 3, 1, 250.00, '2023-06-18'),
(8, 3, 2, 2, 50.00, '2023-06-20'),
(9, 4, 5, 1, 35.00, '2023-06-22'),
(10, 5, 1, 1, 25.00, '2023-06-25'),
(11, 6, 6, 1, 420.00, '2023-07-01'),
(12, 7, 7, 2, 200.00, '2023-07-03'),
(13, 8, 8, 1, 180.00, '2023-07-05'),
(14, 9, 9, 5, 10.00, '2023-07-07'),
(15, 10, 10, 2, 30.00, '2023-07-08'),
(16, 1, 6, 1, 720.00, '2023-07-10'),
(17, 2, 7, 1, 260.00, '2023-07-12'),
(18, 3, 8, 4, 55.00, '2023-07-14'),
(19, 4, 9, 2, 40.00, '2023-07-16'),
(20, 5, 10, 3, 28.00, '2023-07-18'),
(21, 6, 1, 1, 410.00, '2023-07-20'),
(22, 7, 2, 1, 195.00, '2023-07-22'),
(23, 8, 3, 2, 175.00, '2023-07-24'),
(24, 9, 4, 10, 9.00, '2023-07-26'),
(25, 10, 5, 1, 29.00, '2023-07-28');

SELECT * FROM sales;

-- TOTAL REVENUE

SELECT sale_id, quantity,unit_price, (quantity*unit_price) AS total_revenue
FROM sales
ORDER BY total_revenue DESC;

-- Product-wise Total Revenue

SELECT product_name, SUM(quantity * unit_price) AS total_revenue
FROM sales
JOIN products
ON sales.product_id=products.product_id
GROUP BY product_name
ORDER BY total_revenue DESC; 

-- Customer-wise Total Revenue

SELECT customer_name, SUM(quantity * unit_price) AS total_revenue
FROM sales
JOIN customers  
ON sales.customer_id = customers.customer_id
GROUP BY customer_name
ORDER BY total_revenue DESC;

-- Overall Total Revenue

SELECT SUM(quantity * unit_price) AS total_revenue
FROM sales;

-- Sale-wise Profit Margin

SELECT s.sale_id, p.product_name, s.unit_price, p.cost_price,
    ROUND((s.unit_price - p.cost_price) / s.unit_price, 2) AS profit_margin
FROM sales s
JOIN products p ON s.product_id = p.product_id;









