-- https://platform.stratascratch.com/coding/9917-average-salaries/official-solution
WITH avg_sal AS (
    SELECT
        department,
        AVG(salary) AS avg_salary
    FROM employee
    GROUP BY department
)
SELECT
    emp.department,
    emp.first_name,
    emp.salary,
    av.avg_salary
FROM employee AS emp
    JOIN avg_sal AS av
        ON emp.department = av.department
ORDER BY emp.department;
