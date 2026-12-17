CREATE DATABASE SALESMANAGEMENT;

USE SALESMANAGEMENT;
SHOW DATABASES;
CREATE TABLE branches (
    branch_id INT PRIMARY KEY AUTO_INCREMENT,
    branch_name VARCHAR(100) NOT NULL,
    branch_admin_name VARCHAR(100) NOT NULL
);
CREATE TABLE customer_sales (
    sale_id INT PRIMARY KEY AUTO_INCREMENT,
    branch_id INT NOT NULL,
    sale_date DATE NOT NULL,
    name VARCHAR(100) NOT NULL,
    mobile_number VARCHAR(15) UNIQUE,
    product_name VARCHAR(30),
    gross_sales DECIMAL(12,2) NOT NULL,
    received_amount DECIMAL(12,2) DEFAULT 0,
    pending_amount DECIMAL(12,2)
        GENERATED ALWAYS AS
        (gross_sales - received_amount) STORED,
    status ENUM('Open','Close') DEFAULT 'Open',

    FOREIGN KEY (branch_id)
        REFERENCES branches(branch_id)
);
CREATE TABLE users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(100) NOT NULL,
    password VARCHAR(255) NOT NULL,
    branch_id INT,
    role ENUM('Super Admin','Admin') NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,

    FOREIGN KEY (branch_id)
        REFERENCES branches(branch_id)
);
CREATE TABLE payment_splits (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    sale_id INT NOT NULL,
    payment_date DATE NOT NULL,
    amount_paid DECIMAL(12,2) NOT NULL,
    payment_method VARCHAR(50),

    FOREIGN KEY (sale_id)
        REFERENCES customer_sales(sale_id)
);
SHOW TABLES;
USE SALESMANAGEMENT;
USE SALESMANAGEMENT;
INSERT INTO branches
(branch_name, branch_admin_name)
VALUES
('Chennai', 'Arun'),
('Bangalore', 'Kumar'),
('Delhi', 'Priya');
SELECT * FROM branches;
INSERT INTO customer_sales
(branch_id, sale_date, name, mobile_number,
 product_name, gross_sales)
VALUES
(1, '2026-12-01', 'Ravi', '9876543210', 'DS', 20000),
(1, '2026-12-02', 'Priya', '9876543211', 'DA', 30000),
(2, '2026-12-03', 'Karthik', '9876543212', 'BA', 25000),
(2, '2026-12-04', 'Divya', '9876543213', 'FSD', 40000),
(3, '2026-12-05', 'Anand', '9876543214', 'DS', 15000);
SELECT * FROM customer_sales;
INSERT INTO users
(username, password, branch_id, role, email)
VALUES
('superadmin', 'TEMP_PASSWORD', NULL,
 'Super Admin', 'superadmin@example.com'),

('chennai_admin', 'TEMP_PASSWORD', 1,
 'Admin', 'chennai@example.com'),

('bangalore_admin', 'TEMP_PASSWORD', 2,
 'Admin', 'bangalore@example.com'),

('delhi_admin', 'TEMP_PASSWORD', 3,
 'Admin', 'delhi@example.com');
SELECT * FROM users;
INSERT INTO payment_splits
(sale_id, payment_date, amount_paid, payment_method)
VALUES
(1, '2026-12-01', 10000, 'UPI'),
(1, '2026-12-02', 5000, 'Cash'),
(2, '2026-12-02', 30000, 'Card'),
(3, '2026-12-03', 15000, 'UPI'),
(4, '2026-12-04', 20000, 'Cash'),
(5, '2026-12-05', 15000, 'Card');
SELECT * FROM branches;

SELECT * FROM customer_sales;

SELECT * FROM users;

SHOW TABLES;

SELECT * FROM payment_splits;
USE SALESMANAGEMENT;
SHOW TABLES;
DESCRIBE customer_sales;
SELECT * FROM customer_sales;
SELECT * FROM branches;

DELIMITER $$

CREATE TRIGGER after_payment_insert
AFTER INSERT ON payment_splits
FOR EACH ROW
BEGIN
    UPDATE customer_sales
    SET received_amount = (
        SELECT COALESCE(SUM(amount_paid), 0)
        FROM payment_splits
        WHERE sale_id = NEW.sale_id
    )
    WHERE sale_id = NEW.sale_id;
END$$

DELIMITER ;
SHOW TRIGGERS;
SELECT * FROM payment_splits;
SELECT SUM(gross_sales) AS total_gross_sales
FROM customer_sales;

SELECT SUM(received_amount) AS total_received
FROM customer_sales;
SELECT SUM(pending_amount) AS total_pending
FROM customer_sales;
SELECT
    b.branch_name,
    SUM(cs.gross_sales) AS total_sales
FROM branches b
JOIN customer_sales cs
ON b.branch_id = cs.branch_id
GROUP BY b.branch_name;
SELECT
    name,
    gross_sales
FROM customer_sales
ORDER BY gross_sales DESC
LIMIT 3;
show database;
SHOW DATABASES;

