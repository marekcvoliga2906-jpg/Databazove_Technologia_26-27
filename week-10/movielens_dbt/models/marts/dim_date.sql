SELECT DISTINCT
    TO_CHAR(rated_at, 'YYYYMMDD')::INT AS date_id,
    rated_at::DATE AS full_date,
    EXTRACT(YEAR FROM rated_at)::INT AS year,
    EXTRACT(QUARTER FROM rated_at)::INT AS quarter,
    EXTRACT(MONTH FROM rated_at)::INT AS month,
    TO_CHAR(rated_at, 'FMMonth') AS month_name,
    EXTRACT(DAY FROM rated_at)::INT AS day,
    EXTRACT(ISODOW FROM rated_at)::INT AS day_of_week,
    TO_CHAR(rated_at, 'FMDay') AS day_name
FROM {{ ref('stg_ratings') }}
