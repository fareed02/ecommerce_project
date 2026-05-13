SELECT
    order_id,
    customer_id,
    CAST(amount AS INT) AS amount,
    TO_DATE(order_date, 'YYYY-MM-DD') AS order_date
FROM {{ ref('stg_orders') }}
WHERE
    amount ~ '^[0-9]+$'
    AND order_date ~ '^\d{4}-\d{2}-\d{2}$'