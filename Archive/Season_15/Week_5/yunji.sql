-- SELECT > 대장균의 크기에 따라 분류하기 1
-- https://school.programmers.co.kr/learn/courses/30/lessons/299307

SELECT
    id,
    CASE
        WHEN size_of_colony BETWEEN 0 AND 100
            THEN 'LOW'
        WHEN size_of_colony BETWEEN 101 AND 1000
            THEN 'MEDIUM'
        WHEN size_of_colony >= 1001
            THEN 'HIGH'
        ELSE 'UNKNOWN'
    END AS size
FROM ecoli_data
ORDER BY id;
