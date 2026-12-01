SELECT
    od.orderdetailid AS order_detail_id,
    od.orderid AS order_id,
    od.productid AS product_id,
    od.quantity,
    p.price AS unit_price,
    ROUND(od.quantity * p.price, 2) AS total_amount
FROM {{ source('bronze', 'orderdetails') }}
JOIN bronze.products p ON od.productid = p.productid;