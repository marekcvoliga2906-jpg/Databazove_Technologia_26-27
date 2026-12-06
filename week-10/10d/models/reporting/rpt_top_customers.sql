SELECT
    c.customer_name,
    c.country,
    SUM(f.total_amount)::NUMERIC(14, 2) AS sales_amount,
    COUNT(DISTINCT f.order_id)::INT AS order_count,
    ROUND(SUM(f.total_amount) / NULLIF(COUNT(DISTINCT f.order_id), 0), 2) AS average_order_value
FROM {{ ref('fact_sales') }} f
JOIN {{ ref('dim_customer') }} c ON c.customer_key = f.customer_key
GROUP BY c.customer_name, c.country
ORDER BY sales_amount DESC
LIMIT 10
