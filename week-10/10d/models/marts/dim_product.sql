SELECT
    ROW_NUMBER() OVER (ORDER BY p.product_id)::INT AS product_key,
    p.product_id,
    p.product_name,
    p.unit,
    p.unit_price,
    c.category_id,
    c.category_name,
    c.category_description,
    s.supplier_id,
    s.supplier_name,
    s.city AS supplier_city,
    s.country AS supplier_country
FROM {{ ref('stg_products') }} p
LEFT JOIN {{ ref('stg_categories') }} c ON c.category_id = p.category_id
LEFT JOIN {{ ref('stg_suppliers') }} s ON s.supplier_id = p.supplier_id
