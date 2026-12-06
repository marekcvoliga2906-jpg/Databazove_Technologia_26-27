SELECT
    NULLIF(TRIM(education_id), '')::INTEGER AS education_id,
    NULLIF(TRIM(name), '') AS education_name
FROM {{ source('amazonbooks_bronze', 'education_levels') }}
