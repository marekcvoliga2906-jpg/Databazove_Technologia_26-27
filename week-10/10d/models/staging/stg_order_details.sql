SELECT
    od.orderdetailid AS order_detail_id,
    od.orderid AS order_id,
    od.productid AS product_id,
    od.quantity,
    p.unit_price,
    ROUND(od.quantity * p.unit_price, 2) AS total_amount
FROM {{ source('bronze', 'orderdetails') }} od
JOIN {{ ref('stg_products') }} p ON p.product_id = od.productid
