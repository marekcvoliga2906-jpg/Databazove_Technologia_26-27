SELECT
    ROW_NUMBER() OVER (ORDER BY customer_id)::INT AS customer_key,
    customer_id,
    customer_name,
    contact_name,
    address,
    city,
    postal_code,
    country
FROM {{ ref('stg_customers') }}
