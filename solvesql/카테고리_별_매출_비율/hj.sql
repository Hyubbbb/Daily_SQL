SELECT
    category,
    sub_category,
    ROUND(SUM(sales), 2) AS sales_sub_category,
    ROUND(SUM(SUM(sales)) OVER (PARTITION BY category), 2) AS sales_category,
    ROUND(SUM(SUM(sales)) OVER (), 2) AS sales_total,
    ROUND(100.0 * SUM(sales) / SUM(SUM(sales)) OVER (PARTITION BY category), 2) AS pct_in_category,
    ROUND(100.0 * SUM(sales) / SUM(SUM(sales)) OVER (), 2) AS pct_in_total
FROM records
GROUP BY category, sub_category
ORDER BY category, sub_category;
