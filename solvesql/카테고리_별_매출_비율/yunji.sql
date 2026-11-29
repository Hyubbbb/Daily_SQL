WITH sub AS (
    SELECT
        category,
        sub_category,
        SUM(sales) AS sales_sub_category
    FROM records
    WHERE 1=1
    GROUP BY category, sub_category
), cat AS (
    SELECT
        category,
        SUM(sales) AS sales_category
    FROM records
    WHERE 1=1
    GROUP BY category
), tot AS (
    SELECT
        SUM(sales) AS sales_total
    FROM records
    WHERE 1=1
)

SELECT
    sub.category,
    sub.sub_category,
    ROUND(sub.sales_sub_category, 2) AS sales_sub_category,
    ROUND(cat.sales_category, 2) AS sales_category,
    ROUND(tot.sales_total, 2) AS sales_total,
    ROUND(sub.sales_sub_category * 100 / cat.sales_category, 2) AS pct_in_category,
    ROUND(sub.sales_sub_category * 100 / tot.sales_total, 2) AS pct_in_total
FROM sub
INNER JOIN cat
    ON sub.category = cat.category
CROSS JOIN tot
ORDER BY sub.category, sub.sub_category;
