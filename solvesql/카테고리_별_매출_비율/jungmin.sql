WITH sub_tbl AS (
    SELECT
        category,
        sub_category,
        SUM(sales) AS sub_sales
    FROM records
    GROUP BY category, sub_category
),
cate_sales_tbl AS (
    SELECT
        category,
        SUM(sub_sales) AS cate_sales
    FROM sub_tbl
    GROUP BY category
),
tot_sales_tbl AS (
    SELECT SUM(sub_sales) AS total_sales
    FROM sub_tbl
)
SELECT
    s.category,
    s.sub_category,
    ROUND(s.sub_sales, 2) AS sales_sub_category,
    ROUND(c.cate_sales, 2) AS sales_category,
    ROUND(t.total_sales, 2) AS sales_total,
    ROUND(s.sub_sales * 100.0 / c.cate_sales, 2) AS pct_in_category,
    ROUND(s.sub_sales * 100.0 / t.total_sales, 2) AS pct_in_total
FROM sub_tbl AS s
    CROSS JOIN tot_sales_tbl AS t
    JOIN cate_sales_tbl AS c
        ON s.category = c.category
