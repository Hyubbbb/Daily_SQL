-- https://platform.stratascratch.com/coding/10183-total-cost-of-orders/official-solution
SELECT
    c.id,
    c.first_name,
    SUM(o.total_order_cost)
FROM orders AS o
    JOIN customers AS c
        ON c.id = o.cust_id
GROUP BY c.id, c.first_name
ORDER BY c.first_name;
