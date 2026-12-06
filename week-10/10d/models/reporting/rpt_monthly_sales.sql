SELECT
    d.year,
    d.month,
    d.month_name,
    SUM(f.total_amount)::NUMERIC(14, 2) AS sales_amount,
    COUNT(DISTINCT f.order_id)::INT AS order_count,
    SUM(f.quantity)::INT AS units_sold,
    ROUND(SUM(f.total_amount) / NULLIF(COUNT(DISTINCT f.order_id), 0), 2) AS average_order_value
FROM {{ ref('fact_sales') }} f
JOIN {{ ref('dim_date') }} d ON d.date_key = f.date_key
GROUP BY d.year, d.month, d.month_name
