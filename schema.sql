CREATE DATABASE customer_lifetime_project;
USE customer_lifetime_project;

use customer_lifetime_project;
select * from orders;
select * from customers;

CREATE TABLE customers (
    customer_id INT,
    customer_name VARCHAR(50)
);

CREATE TABLE orders (
    invoice_no INT,
    customer_id INT,
    order_date DATE,
    quantity INT,
    unit_price DECIMAL(10,2)
);
select * from customers;
select * from orders;

