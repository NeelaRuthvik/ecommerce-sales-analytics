-- Overall E-commerce Business Performance
-- Revenue is based on order items (product price + freight), not payment totals.

SELECT
    (SELECT COUNT(*) FROM orders) AS total_orders,
    (SELECT COUNT(*) FROM orders
     WHERE order_status = 'delivered') AS delivered_orders,
    (SELECT COUNT(DISTINCT customer_unique_id)
     FROM customers) AS unique_customers,
    (SELECT COUNT(*) FROM sellers) AS total_sellers,
    (SELECT COUNT(*) FROM products) AS total_products,
    (SELECT ROUND(SUM(price), 2)
     FROM order_items) AS product_revenue,
    (SELECT ROUND(SUM(freight_value), 2)
     FROM order_items) AS total_freight,
    (SELECT ROUND(SUM(price + freight_value), 2)
     FROM order_items) AS total_revenue,
    (SELECT ROUND(AVG(order_value), 2)
     FROM (
         SELECT order_id,
                SUM(price + freight_value) AS order_value
         FROM order_items
         GROUP BY order_id
     )) AS average_order_value;
