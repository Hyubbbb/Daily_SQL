WITH coordinate AS (
    SELECT
        MIN(lat_n) AS a,
        MAX(lat_n) AS b,
        MIN(long_w) AS c,
        MAX(long_w) AS d
    FROM station
)
SELECT ROUND(SQRT(POW(a - b, 2) + POW(c - d, 2)), 4)
FROM coordinate
