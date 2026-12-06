SELECT
    productid AS product_id,
    TRIM(productname) AS product_name,
    supplierid AS supplier_id,
    categoryid AS category_id,
    TRIM(unit) AS unit,
    price::NUMERIC(10, 2) AS unit_price
FROM {{ source('bronze', 'products') }}
