SELECT *
FROM {{ ref('fact_rating') }}
WHERE rating < 1 OR rating > 5
