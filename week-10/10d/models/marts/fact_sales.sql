{{ config(
    indexes=[
        {'columns': ['order_id']},
        {'columns': ['date_key']},
        {'columns': ['customer_key']},
        {'columns': ['product_key']}
    ]
) }}

SELECT
    ROW_NUMBER() OVER (ORDER BY od.order_detail_id)::INT AS sales_key,
    o.order_id,
    od.order_detail_id,
    d.date_key,
    dc.customer_key,
    de.employee_key,
    dp.product_key,
    ds.shipper_key,
    od.quantity,
    dp.unit_price,
    ROUND(od.quantity * dp.unit_price, 2) AS total_amount
FROM {{ ref('stg_order_details') }} od
JOIN {{ ref('stg_orders') }} o ON o.order_id = od.order_id
JOIN {{ ref('dim_date') }} d ON d.full_date = o.order_date
JOIN {{ ref('dim_customer') }} dc ON dc.customer_id = o.customer_id
JOIN {{ ref('dim_employee') }} de ON de.employee_id = o.employee_id
JOIN {{ ref('dim_product') }} dp ON dp.product_id = od.product_id
JOIN {{ ref('dim_shipper') }} ds ON ds.shipper_id = o.shipper_id
