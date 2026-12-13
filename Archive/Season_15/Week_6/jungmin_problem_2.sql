-- https://platform.stratascratch.com/coding/10024-wine-varieties-tasted-by-roger-voss/official-solution
SELECT DISTINCT variety
FROM winemag_p2
WHERE 1=1
    AND taster_name = 'Roger Voss'
    AND region_1 IS NOT NULL;
