SELECT
    employeeid AS employee_id,
    TRIM(firstname) AS first_name,
    TRIM(lastname) AS last_name,
    TRIM(firstname) || ' ' || TRIM(lastname) AS full_name,
    birthdate AS birth_date,
    TRIM(photo) AS photo,
    TRIM(notes) AS notes
FROM {{ source('bronze', 'employees') }}