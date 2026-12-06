SELECT
    NULLIF(TRIM(user_id), '')::INTEGER AS user_id,
    NULLIF(TRIM(first_name), '') AS first_name,
    NULLIF(TRIM(last_name), '') AS last_name,
    NULLIF(TRIM(age), '')::SMALLINT AS age,
    INITCAP(LOWER(NULLIF(TRIM(gender), ''))) AS gender,
    NULLIF(TRIM(occupation_id), '')::INTEGER AS occupation_id,
    NULLIF(TRIM(education_id), '')::INTEGER AS education_id
FROM {{ source('amazonbooks_bronze', 'users') }}
