-- Saudi Red Crescent reports by region, 2019 to 2024
-- Source: Saudi Open Data Portal (open.data.gov.sa)
-- Note: the header row and the total row were imported as data rows,
-- so every query filters them out using col_1.

-- 1) Reports per region in 2019 and 2024
SELECT col_2, col_3, col_8
FROM data
WHERE CAST(col_1 AS INTEGER) > 0;

-- 2) Growth from 2019 to 2024, highest first
SELECT col_2 AS region,
       col_3 AS y2019,
       col_8 AS y2024,
       ROUND((col_8 - col_3) * 100.0 / col_3, 1) AS growth_pct
FROM data
WHERE CAST(col_1 AS INTEGER) > 0
ORDER BY growth_pct DESC;