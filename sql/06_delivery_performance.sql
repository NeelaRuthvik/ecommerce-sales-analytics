-- Delivery performance for delivered orders with both timestamps available

SELECT
    COUNT(*) AS total_delivered_orders,
    ROUND(
        AVG(
            JULIANDAY(order_delivered_customer_date) -
            JULIANDAY(order_purchase_timestamp)
        ), 2
    ) AS average_delivery_days,
    ROUND(
        AVG(
            JULIANDAY(order_estimated_delivery_date) -
            JULIANDAY(order_delivered_customer_date)
        ), 2
    ) AS average_days_early,
    SUM(
        CASE
            WHEN order_delivered_customer_date >
                 order_estimated_delivery_date
            THEN 1 ELSE 0
        END
    ) AS late_deliveries,
    SUM(
        CASE
            WHEN order_delivered_customer_date <=
                 order_estimated_delivery_date
            THEN 1 ELSE 0
        END
    ) AS on_time_or_early_deliveries
FROM orders
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL
  AND order_estimated_delivery_date IS NOT NULL;
