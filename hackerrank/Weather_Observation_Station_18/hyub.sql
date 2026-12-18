WITH p1_p2 AS (
    SELECT
        MIN(lat_n) AS a,
        MIN(long_w) AS b,
        MAX(lat_n) AS c,
        MAX(long_w) AS d
    FROM station
)
SELECT
    ROUND((c - a) + (d - b), 4) AS manhattan_distance
FROM p1_p2