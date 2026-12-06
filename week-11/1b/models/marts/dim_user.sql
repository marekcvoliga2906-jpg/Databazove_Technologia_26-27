SELECT
    user_id,
    first_name,
    last_name,
    age,
    gender,
    occupation_id,
    education_id
FROM {{ ref('stg_users') }}
