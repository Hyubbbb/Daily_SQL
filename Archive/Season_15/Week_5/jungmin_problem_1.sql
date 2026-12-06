-- https://platform.stratascratch.com/coding/10353-workers-with-the-highest-salaries/official-solution
WITH joined_workers AS (
    SELECT
        w.salary,
        t.worker_title
    FROM worker AS w
        INNER JOIN title AS t
            ON w.worker_id = t.worker_ref_id
    WHERE 1=1
        AND t.worker_title IS NOT NULL
),
max_sal AS (
    SELECT MAX(salary) AS max_salary
    FROM joined_workers
)
SELECT j.worker_title AS best_paid_title
FROM joined_workers AS j
    INNER JOIN max_sal AS m
        ON j.salary = m.max_salary
ORDER BY best_paid_title;
