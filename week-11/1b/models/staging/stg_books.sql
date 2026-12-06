WITH cleaned AS (
    SELECT
        NULLIF(TRIM(isbn), '') AS isbn,
        NULLIF(TRIM(title), '') AS title,
        NULLIF(TRIM(author), '') AS author,
        CASE
            WHEN TRIM(release_year) ~ '^[0-9]{4}$' THEN TRIM(release_year)::SMALLINT
        END AS release_year,
        NULLIF(TRIM(publisher), '') AS publisher
    FROM {{ source('amazonbooks_bronze', 'books') }}
),
deduplicated AS (
    SELECT
        *,
        ROW_NUMBER() OVER (
            PARTITION BY isbn
            ORDER BY title, author NULLS LAST, release_year NULLS LAST, publisher NULLS LAST
        ) AS row_num
    FROM cleaned
)
SELECT
    isbn,
    title,
    author,
    release_year,
    publisher
FROM deduplicated
WHERE row_num = 1
