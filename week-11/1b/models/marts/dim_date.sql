WITH rating_dates AS (
    SELECT DISTINCT CAST(rated_at AS DATE) AS calendar_date
    FROM {{ ref('stg_ratings') }}
)
SELECT
    TO_CHAR(calendar_date, 'YYYYMMDD')::INTEGER AS date_id,
    calendar_date,
    EXTRACT(YEAR FROM calendar_date)::SMALLINT AS year,
    EXTRACT(QUARTER FROM calendar_date)::SMALLINT AS quarter,
    EXTRACT(MONTH FROM calendar_date)::SMALLINT AS month,
    TRIM(TO_CHAR(calendar_date, 'Month')) AS month_name,
    EXTRACT(ISODOW FROM calendar_date)::SMALLINT AS day_of_week
FROM rating_dates
