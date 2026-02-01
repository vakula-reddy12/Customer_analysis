
/* 1. View all customers */
SELECT * FROM Customers;


/* 2. Total number of customers */
SELECT COUNT(*) AS total_customers
FROM Customers;


/* 3. Total orders placed */
SELECT COUNT(*) AS total_orders
FROM Orders;


/* 4. Total revenue */
SELECT SUM(amount) AS total_revenue
FROM Orders;


/* 5. Average order value */
SELECT AVG(amount) AS avg_order_value
FROM Orders;


/* 6. Revenue per customer */
SELECT customer_id,
       SUM(amount) AS total_spent
FROM Orders
GROUP BY customer_id;


/* 7. Top 5 customers by spending */
SELECT customer_id,
       SUM(amount) AS total_spent
FROM Orders
GROUP BY customer_id
ORDER BY total_spent DESC
LIMIT 5;


/* 8. Monthly revenue */
SELECT DATE_FORMAT(order_date, '%Y-%m') AS month,
       SUM(amount) AS revenue
FROM Orders
GROUP BY month
ORDER BY month;


/* 9. Orders count per month */
SELECT DATE_FORMAT(order_date, '%Y-%m') AS month,
       COUNT(*) AS orders_count
FROM Orders
GROUP BY month;


/* 10. Customer + order details (JOIN) */
SELECT c.customer_name,
       o.order_id,
       o.amount,
       o.order_date
FROM Customers c
JOIN Orders o
ON c.customer_id = o.customer_id;


/* 11. Product sales summary (JOIN) */
SELECT p.product_name,
       SUM(o.quantity) AS total_quantity
FROM Orders o
JOIN Products p
ON o.product_id = p.product_id
GROUP BY p.product_name;


/* 12. Most selling product */
SELECT p.product_name,
       SUM(o.quantity) AS qty
FROM Orders o
JOIN Products p
ON o.product_id = p.product_id
GROUP BY p.product_name
ORDER BY qty DESC
LIMIT 1;


/* 13. Revenue by product category */
SELECT p.category,
       SUM(o.amount) AS revenue
FROM Orders o
JOIN Products p
ON o.product_id = p.product_id
GROUP BY p.category
ORDER BY revenue DESC;


/* 14. Revenue by city */
SELECT c.city,
       SUM(o.amount) AS revenue
FROM Orders o
JOIN Customers c
ON o.customer_id = c.customer_id
GROUP BY c.city;


/* 15. Three table join (Customer + Product + Order) */
SELECT c.customer_name,
       p.product_name,
       o.quantity,
       o.amount,
       o.order_date
FROM Orders o
JOIN Customers c ON o.customer_id = c.customer_id
JOIN Products p ON o.product_id = p.product_id;


/* 16. Customers who placed more than 1 order (repeat customers) */
SELECT customer_id,
       COUNT(*) AS order_count
FROM Orders
GROUP BY customer_id
HAVING COUNT(*) > 1;


/* 17. First purchase date of each customer */
SELECT customer_id,
       MIN(order_date) AS first_order
FROM Orders
GROUP BY customer_id;


/* 18. Last purchase date of each customer */
SELECT customer_id,
       MAX(order_date) AS last_order
FROM Orders
GROUP BY customer_id;


/* 19. Customers who spent above average */
SELECT customer_id,
       SUM(amount) AS total_spent
FROM Orders
GROUP BY customer_id
HAVING total_spent > (
    SELECT AVG(total_spent)
    FROM (
        SELECT SUM(amount) AS total_spent
        FROM Orders
        GROUP BY customer_id
    ) t
);


/* 20. Customer lifetime value ranking */
SELECT customer_id,
       SUM(amount) AS lifetime_value
FROM Orders
GROUP BY customer_id
ORDER BY lifetime_value DESC;


