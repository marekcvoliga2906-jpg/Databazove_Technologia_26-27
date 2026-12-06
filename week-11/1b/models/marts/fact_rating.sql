SELECT
    ratings.rating_id,
    ratings.user_id,
    ratings.isbn,
    TO_CHAR(CAST(ratings.rated_at AS DATE), 'YYYYMMDD')::INTEGER AS date_id,
    ratings.rated_at,
    ratings.rating,
    1::INTEGER AS rating_count
FROM {{ ref('stg_ratings') }} AS ratings
