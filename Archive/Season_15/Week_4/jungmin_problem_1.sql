-- https://platform.stratascratch.com/coding/10299-finding-updated-records
WITH ranked_salary AS (
    SELECT
        id,
        first_name,
        last_name,
        department_id,
        salary,
        ROW_NUMBER() OVER (
            PARTITION BY id
            ORDER BY salary DESC
        ) AS rn
    FROM ms_employee_salary
)

SELECT
    id,
    first_name,
    last_name,
    department_id,
    salary
FROM ranked_salary
WHERE 1=1
    AND rn = 1
ORDER BY id;
