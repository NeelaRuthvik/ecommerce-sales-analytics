-- Monthly order cancellation analysis

SELECT
    STRFTIME('%Y-%m', order_purchase_timestamp) AS sales_month,
    COUNT(*) AS total_orders,
    SUM(
        CASE
            WHEN order_status = 'canceled' THEN 1
            ELSE 0
        END
    ) AS cancelled_orders,
    ROUND(
        100.0 * SUM(
            CASE
                WHEN order_status = 'canceled' THEN 1
                ELSE 0
            END
        ) / COUNT(*),
        2
    ) AS cancellation_percentage
FROM orders
GROUP BY sales_month
ORDER BY sales_month;
