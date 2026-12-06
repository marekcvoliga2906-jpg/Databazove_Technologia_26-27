SELECT
    COALESCE(p.category_name, 'Uncategorized') AS category_name,
    SUM(f.total_amount)::NUMERIC(14, 2) AS sales_amount,
    SUM(f.quantity)::INT AS units_sold,
    COUNT(DISTINCT f.order_id)::INT AS order_count
FROM {{ ref('fact_sales') }} f
JOIN {{ ref('dim_product') }} p ON p.product_key = f.product_key
GROUP BY COALESCE(p.category_name, 'Uncategorized')
