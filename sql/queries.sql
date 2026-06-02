-- SELECT
SELECT * FROM customers;

-- WHERE
SELECT *
FROM orders
WHERE total_amount > 500;

-- ORDER BY
SELECT *
FROM orders
ORDER BY total_amount DESC;

-- GROUP BY
SELECT customer_id,
       SUM(total_amount) AS total_sales
FROM orders
GROUP BY customer_id;

-- AVG
SELECT AVG(total_amount) AS average_order
FROM orders;

-- INNER JOIN
SELECT c.customer_name,
       o.order_id,
       o.total_amount
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id;

-- SUBQUERY
SELECT *
FROM orders
WHERE total_amount >
(
    SELECT AVG(total_amount)
    FROM orders
);

-- VIEW
CREATE VIEW customer_sales AS
SELECT customer_id,
       SUM(total_amount) AS total_sales
FROM orders
GROUP BY customer_id;

SELECT * FROM customer_sales;

-- INDEX
CREATE INDEX idx_customer
ON orders(customer_id);