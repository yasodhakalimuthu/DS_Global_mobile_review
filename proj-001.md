# &#x20; **proj-001**



## **Sales Intelligence Hub**

## 

## **project link  : http://localhost:8501/**



## **streamlit link: streamlit run yourscript.py**



**terminal code : python -m streamlit run app.py**



CREATE DATABASE SALESMANAGEMENT;

USE SALESMANAGEMENT;

SHOW DATABASES;

CREATE TABLE branches (

&#x20;   branch\_id INT PRIMARY KEY AUTO\_INCREMENT,

&#x20;   branch\_name VARCHAR(100) NOT NULL,

&#x20;   branch\_admin\_name VARCHAR(100) NOT NULL

);

CREATE TABLE customer\_sales (

&#x20;   sale\_id INT PRIMARY KEY AUTO\_INCREMENT,

&#x20;   branch\_id INT NOT NULL,

&#x20;   sale\_date DATE NOT NULL,

&#x20;   name VARCHAR(100) NOT NULL,

&#x20;   mobile\_number VARCHAR(15) UNIQUE,

&#x20;   product\_name VARCHAR(30),

&#x20;   gross\_sales DECIMAL(12,2) NOT NULL,

&#x20;   received\_amount DECIMAL(12,2) DEFAULT 0,

&#x20;   pending\_amount DECIMAL(12,2)

&#x20;       GENERATED ALWAYS AS

&#x20;       (gross\_sales - received\_amount) STORED,

&#x20;   status ENUM('Open','Close') DEFAULT 'Open',



&#x20;   FOREIGN KEY (branch\_id)

&#x20;       REFERENCES branches(branch\_id)

);

CREATE TABLE users (

&#x20;   user\_id INT PRIMARY KEY AUTO\_INCREMENT,

&#x20;   username VARCHAR(100) NOT NULL,

&#x20;   password VARCHAR(255) NOT NULL,

&#x20;   branch\_id INT,

&#x20;   role ENUM('Super Admin','Admin') NOT NULL,

&#x20;   email VARCHAR(255) UNIQUE NOT NULL,



&#x20;   FOREIGN KEY (branch\_id)

&#x20;       REFERENCES branches(branch\_id)

);

CREATE TABLE payment\_splits (

&#x20;   payment\_id INT PRIMARY KEY AUTO\_INCREMENT,

&#x20;   sale\_id INT NOT NULL,

&#x20;   payment\_date DATE NOT NULL,

&#x20;   amount\_paid DECIMAL(12,2) NOT NULL,

&#x20;   payment\_method VARCHAR(50),



&#x20;   FOREIGN KEY (sale\_id)

&#x20;       REFERENCES customer\_sales(sale\_id)

);

SHOW TABLES;

USE SALESMANAGEMENT;

USE SALESMANAGEMENT;

INSERT INTO branches

(branch\_name, branch\_admin\_name)

VALUES

('Chennai', 'Arun'),

('Bangalore', 'Kumar'),

('Delhi', 'Priya');

SELECT \* FROM branches;

INSERT INTO customer\_sales

(branch\_id, sale\_date, name, mobile\_number,

&#x20;product\_name, gross\_sales)

VALUES

(1, '2026-12-01', 'Ravi', '9876543210', 'DS', 20000),

(1, '2026-12-02', 'Priya', '9876543211', 'DA', 30000),

(2, '2026-12-03', 'Karthik', '9876543212', 'BA', 25000),

(2, '2026-12-04', 'Divya', '9876543213', 'FSD', 40000),

(3, '2026-12-05', 'Anand', '9876543214', 'DS', 15000);

SELECT \* FROM customer\_sales;

INSERT INTO users

(username, password, branch\_id, role, email)

VALUES

('superadmin', 'TEMP\_PASSWORD', NULL,

&#x20;'Super Admin', 'superadmin@example.com'),



('chennai\_admin', 'TEMP\_PASSWORD', 1,

&#x20;'Admin', 'chennai@example.com'),



('bangalore\_admin', 'TEMP\_PASSWORD', 2,

&#x20;'Admin', 'bangalore@example.com'),



('delhi\_admin', 'TEMP\_PASSWORD', 3,

&#x20;'Admin', 'delhi@example.com');

SELECT \* FROM users;

INSERT INTO payment\_splits

(sale\_id, payment\_date, amount\_paid, payment\_method)

VALUES

(1, '2026-12-01', 10000, 'UPI'),

(1, '2026-12-02', 5000, 'Cash'),

(2, '2026-12-02', 30000, 'Card'),

(3, '2026-12-03', 15000, 'UPI'),

(4, '2026-12-04', 20000, 'Cash'),

(5, '2026-12-05', 15000, 'Card');

SELECT \* FROM branches;



SELECT \* FROM customer\_sales;



SELECT \* FROM users;



SHOW TABLES;



SELECT \* FROM payment\_splits;

USE SALESMANAGEMENT;

SHOW TABLES;

DESCRIBE customer\_sales;

SELECT \* FROM customer\_sales;



Step 1: Create the trigger

Open MySQL Workbench and execute:



USE sales\_management;



DELIMITER $$



CREATE TRIGGER after\_payment\_insert

AFTER INSERT ON payment\_splits

FOR EACH ROW

BEGIN

&#x20;   UPDATE customer\_sales

&#x20;   SET received\_amount = (

&#x20;       SELECT COALESCE(SUM(amount\_paid), 0)

&#x20;       FROM payment\_splits

&#x20;       WHERE sale\_id = NEW.sale\_id

&#x20;   )

&#x20;   WHERE sale\_id = NEW.sale\_id;

END$$



DELIMITER ;



Step 1: Calculate total gross sales



SELECT SUM(gross\_sales) AS total\_gross\_sales

FROM customer\_sales;



Step 2: Calculate total received amount



SELECT SUM(received\_amount) AS total\_received

FROM customer\_sales;

Step 3: Calculate total pending amount

SELECT SUM(pending\_amount) AS total\_pending

FROM customer\_sales;

Step 4: Branch-wise sales report



SELECT

&#x20;   b.branch\_name,

&#x20;   SUM(cs.gross\_sales) AS total\_sales

FROM branches b

JOIN customer\_sales cs

ON b.branch\_id = cs.branch\_id



Step 5: Find the top 3 customers by sales



SELECT

&#x20;   name,

&#x20;   gross\_sales

FROM customer\_sales

ORDER BY gross\_sales DESC

LIMIT 3;





GROUP BY b.branch\_name;



SHOW TABLE;



FINALLY WE GO TO VS CODE OPEN FOLDER--->open py.file



import mysql.connector



mydb = mysql.connector.connect(

&#x20;   host="localhost",

&#x20;   user="root",

&#x20;   password="root123",

&#x20;   database="salesmanagement"

)



cursor = mydb.cursor()



cursor.execute("SELECT \* FROM customer\_sales")



records = cursor.fetchall()



for row in records:

&#x20;   print(row)



cursor.close()

mydb.close()







import mysql.connector



mydb = mysql.connector.connect(

&#x20;   host="localhost",

&#x20;   user="root",

&#x20;   password="root123",

&#x20;   database="salesmanagement"

)



cursor = mydb.cursor()



cursor.execute("SELECT \* FROM customer\_sales")



records = cursor.fetchall()



for row in records:

&#x20;   print(row)



cursor.close()

mydb.close()

Step 3: Build your first Streamlit application

Open app.py and paste this code:4



import streamlit as st

import mysql.connector

import pandas as pd



st.set\_page\_config(

&#x20;   page\_title="Sales Intelligence Hub",

&#x20;   layout="wide"

)



st.title("Sales Intelligence Hub")

st.subheader("Branch-Based Sales Management System")



try:

&#x20;   mydb = mysql.connector.connect(

&#x20;       host="localhost",

&#x20;       user="root",

&#x20;       password="root123",

&#x20;       database="salesmanagement"

&#x20;   )



&#x20;   query = "SELECT \* FROM customer\_sales"



&#x20;   df = pd.read\_sql(query, mydb)



&#x20;   st.success("Database Connected Successfully!")



&#x20;   st.write("### Customer Sales Records")

&#x20;   st.dataframe(df, use\_container\_width=True)



&#x20;   mydb.close()



except Exception as e:

&#x20;   st.error(f"Database Error: {e}")

