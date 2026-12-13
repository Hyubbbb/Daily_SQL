-- https://platform.stratascratch.com/coding/10127-calculate-samanthas-and-lisas-total-sales-revenue/official-solution
SELECT SUM(sales_revenue) AS total_revenue
FROM sales_performance 
WHERE 1=1
    AND salesperson = 'Samantha'
    OR salesperson = 'Lisa';
