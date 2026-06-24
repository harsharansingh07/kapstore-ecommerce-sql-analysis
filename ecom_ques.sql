-- SELECT SUM(amount) AS total_revenue FROM payments;
-- SELECT p.product_name,
--        SUM(oi.quantity * p.price) AS revenue
-- FROM order_items oi
-- JOIN products p ON oi.product_id = p.product_id
-- JOIN orders o ON oi.order_id = o.order_id
-- WHERE o.order_status = 'Delivered'
-- GROUP BY p.product_name
-- ORDER BY revenue DESC;
-- SELECT * FROM customers;
-- SELECT * FROM order_items;
-- SELECT * FROM orders;
-- SELECT * FROM products;
-- SELECT * FROM payments;

-- SELECT c.name,
--        SUM(oi.quantity * p.price) AS spend
-- FROM order_items oi
-- JOIN orders o ON oi.order_id = o.order_id
-- JOIN customers c ON o.customer_id = c.customer_id
-- JOIN products p ON oi.product_id = p.product_id
-- GROUP BY c.name
-- ORDER BY spend DESC;




-- SELECT * FROM customers;
-- SELECT * FROM order_items;
-- SELECT * FROM orders;
-- SELECT * FROM products;
-- SELECT * FROM payments;

SELECT p.product_name,SUM(quantity) AS total_sales 
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
JOIN orders o ON o.order_id = oi.order_id
WHERE order_status ='Delivered'
GROUP BY p.product_name
ORDER BY total_sales DESC;




