WITH points AS (
    SELECT
        MIN(lat_n) AS a,
        MIN(long_w) AS b,
        MAX(lat_n) AS c,
        MAX(long_w) AS d
    FROM station
)
SELECT
    ROUND(ABS(c - a) + ABS(d - b), 4) AS manhattan_distance
FROM points;
