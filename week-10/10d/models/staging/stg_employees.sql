SELECT
    employeeid AS employee_id,
    TRIM(firstname) AS first_name,
    TRIM(lastname) AS last_name,
    TRIM(firstname) || ' ' || TRIM(lastname) AS full_name,
    birthdate::DATE AS birth_date,
    TRIM(photo) AS photo,
    TRIM(notes) AS notes
FROM {{ source('bronze', 'employees') }}
