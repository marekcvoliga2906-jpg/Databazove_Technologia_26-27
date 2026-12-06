SELECT
    date.year,
    date.month,
    date.month_name,
    COUNT(*) AS ratings_count,
    ROUND(AVG(rating.rating), 2) AS average_rating
FROM {{ ref('fact_rating') }} AS rating
JOIN {{ ref('dim_date') }} AS date
    ON rating.date_id = date.date_id
GROUP BY date.year, date.month, date.month_name
