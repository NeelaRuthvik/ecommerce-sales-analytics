-- Payment method performance

SELECT
    p.payment_type,
    COUNT(DISTINCT p.order_id) AS total_orders,
    COUNT(*) AS total_transactions,
    ROUND(SUM(p.payment_value), 2) AS total_payment_value,
    ROUND(AVG(p.payment_value), 2) AS average_payment_value,
    ROUND(AVG(p.payment_installments), 2) AS average_installments,
    ROUND(
        100.0 * SUM(p.payment_value) /
        (SELECT SUM(payment_value) FROM payments),
        2
    ) AS revenue_percentage
FROM payments p
GROUP BY p.payment_type
ORDER BY total_payment_value DESC;
