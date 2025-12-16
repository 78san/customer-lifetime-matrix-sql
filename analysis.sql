#Q1. View customers
SELECT * FROM customers;

#Q2. View orders 
SELECT * FROM orders;

#Q3. Total number of customers 
SELECT COUNT(*) AS total_customers
FROM customers;

#Q4. Total number of orders 
SELECT COUNT(*) AS total_orders
FROM orders;

#Q5.Orders per customer
SELECT
    customer_id,
    COUNT(invoice_no) AS total_orders
FROM orders
GROUP BY customer_id;

#Q6. Revenue per order 
SELECT
    invoice_no,
    customer_id,
    quantity,
    unit_price,
    quantity * unit_price AS revenue
FROM orders;

#Q7. Total revenue per customer */
SELECT
    customer_id,
    SUM(quantity * unit_price) AS total_revenue
FROM orders
GROUP BY customer_id;

#Q8.Find the first order date and last order date for each customer.
SELECT
    customer_id,
    MIN(order_date) AS first_order_date,
    MAX(order_date) AS last_order_date
FROM orders
GROUP BY customer_id;

#Q9. Calculate the total quantity of products purchased by each customer.
SELECT
    customer_id,
    SUM(quantity) AS total_quantity_purchased
FROM orders
GROUP BY customer_id;


#Q10. Find the average order value for each customer.
SELECT
    customer_id,
    AVG(quantity * unit_price) AS average_order_value
FROM orders
GROUP BY customer_id;




