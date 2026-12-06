WITH cleaned AS (
    SELECT
        NULLIF(TRIM(isbn), '') AS isbn,
        NULLIF(TRIM(user_id), '')::INTEGER AS user_id,
        NULLIF(TRIM(rating), '')::NUMERIC(2, 1) AS rating,
        NULLIF(TRIM(rated_at), '')::TIMESTAMP AS rated_at
    FROM {{ source('amazonbooks_bronze', 'ratings') }}
),
identified AS (
    SELECT
        ROW_NUMBER() OVER (ORDER BY rated_at, user_id, isbn)::BIGINT AS rating_id,
        isbn,
        user_id,
        rating,
        rated_at
    FROM cleaned
)
SELECT
    rating_id,
    isbn,
    user_id,
    rating,
    rated_at
FROM identified
