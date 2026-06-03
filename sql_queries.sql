SELECT * FROM orders LIMIT 5;
SELECT * FROM customers LIMIT 5;
SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public';
SELECT COUNT(*) FROM customers;
SELECT COUNT(*) FROM orders;
SELECT * FROM customers LIMIT 10;
SELECT *
FROM orders
WHERE order_status = 'delivered';
SELECT *
FROM orders
ORDER BY order_purchase_timestamp DESC;
SELECT order_status,
COUNT(*) AS total_orders
FROM orders
GROUP BY order_status;
SELECT
o.order_id,
c.customer_city,
c.customer_state
FROM orders o
INNER JOIN customers c
ON o.customer_id = c.customer_id
LIMIT 20;
SELECT
c.customer_id,
o.order_id
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id
LIMIT 20;
SELECT
c.customer_id,
o.order_id
FROM customers c
RIGHT JOIN orders o
ON c.customer_id = o.customer_id
LIMIT 20;
SELECT COUNT(*) AS total_orders
FROM orders;
SELECT customer_state,
COUNT(*) AS total_customers
FROM customers
GROUP BY customer_state
ORDER BY total_customers DESC;
SELECT *
FROM orders
WHERE customer_id IN
(
SELECT customer_id
FROM customers
WHERE customer_state = 'SP'
)
LIMIT 20;
SELECT *
FROM delivered_orders
LIMIT 10;
CREATE INDEX idx_customer
ON orders(customer_id);