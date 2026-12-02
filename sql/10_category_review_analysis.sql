-- Customer satisfaction by product category
-- Reviews can be repeated across item rows when an order contains
-- multiple items in the same category; COUNT(DISTINCT review_id)
-- avoids counting the same review more than once per category.

SELECT
    COALESCE(
        ct.product_category_name_english,
        p.product_category_name,
        'Unknown'
    ) AS product_category,
    COUNT(DISTINCT r.review_id) AS total_reviews,
    ROUND(AVG(r.review_score), 2) AS average_review_score,
    COUNT(DISTINCT CASE
        WHEN r.review_score = 5 THEN r.review_id
    END) AS five_star_reviews,
    COUNT(DISTINCT CASE
        WHEN r.review_score <= 2 THEN r.review_id
    END) AS negative_reviews
FROM reviews r
JOIN order_items oi
    ON r.order_id = oi.order_id
JOIN products p
    ON oi.product_id = p.product_id
LEFT JOIN category_translation ct
    ON p.product_category_name = ct.product_category_name
WHERE r.review_score IS NOT NULL
GROUP BY product_category
HAVING COUNT(DISTINCT r.review_id) >= 50
ORDER BY average_review_score DESC;
