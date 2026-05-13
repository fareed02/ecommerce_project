SELECT
    customer_id,
    SUM(amount) AS total_spent,
    COUNT(*) AS total_orders
FROM {{ ref('silver_orders') }}
GROUP BY customer_id