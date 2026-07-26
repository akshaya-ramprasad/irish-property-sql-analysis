-- ============================================================
-- Query 13: Counties with Fastest Price Growth 2019-2024
-- Skill: CTE, multi-year comparison, percentage change
-- Insight: Which counties have seen the biggest price increases?
-- ============================================================

WITH base_year AS (
    SELECT
        county,
        ROUND(AVG(price), 0) AS avg_price_2019
    FROM property_sales
    WHERE STRFTIME('%Y', date_of_sale) = '2019'
        AND not_full_market_price = 'No'
    GROUP BY county
),
current_year AS (
    SELECT
        county,
        ROUND(AVG(price), 0) AS avg_price_2024
    FROM property_sales
    WHERE STRFTIME('%Y', date_of_sale) = '2024'
        AND not_full_market_price = 'No'
    GROUP BY county
)
SELECT
    b.county,
    b.avg_price_2019,
    c.avg_price_2024,
    ROUND((c.avg_price_2024 - b.avg_price_2019) / b.avg_price_2019 * 100, 1) AS growth_pct_5yr,
    ROUND(c.avg_price_2024 - b.avg_price_2019, 0)                            AS absolute_increase
FROM base_year b
JOIN current_year c ON b.county = c.county
WHERE b.avg_price_2019 IS NOT NULL AND c.avg_price_2024 IS NOT NULL
ORDER BY growth_pct_5yr DESC;
