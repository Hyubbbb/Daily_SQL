WITH sub AS (
    SELECT
        category,
        sub_category,
        SUM(sales) AS sales_sub_category
    FROM records
    GROUP BY category, sub_category
), cat AS (
    SELECT
        category,
        SUM(sales_sub_category) AS sales_category
    FROM sub
    GROUP BY category
), tot AS (
    SELECT
        SUM(sales_sub_category) AS sales_total
    FROM sub
)

SELECT
    s.category,
    s.sub_category,
    ROUND(s.sales_sub_category, 2) AS sales_sub_category,
    ROUND(c.sales_category, 2) AS sales_category,
    ROUND(t.sales_total, 2) AS sales_total,
    ROUND(100.0 * s.sales_sub_category / c.sales_category, 2) AS pct_in_category,
    ROUND(100.0 * s.sales_sub_category / t.sales_total, 2) AS pct_in_total
FROM sub AS s
    INNER JOIN cat AS c
        ON s.category = c.category
    CROSS JOIN tot AS t
ORDER BY s.category, s.sub_category;
