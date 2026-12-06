SELECT
    education.education_name,
    COUNT(*) AS ratings_count,
    ROUND(AVG(rating.rating), 2) AS average_rating
FROM {{ ref('fact_rating') }} AS rating
JOIN {{ ref('dim_user') }} AS user_dim
    ON rating.user_id = user_dim.user_id
JOIN {{ ref('dim_education_level') }} AS education
    ON user_dim.education_id = education.education_id
GROUP BY education.education_id, education.education_name
