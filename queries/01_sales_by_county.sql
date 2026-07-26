-- ============================================================
-- Query 01: Total Sales Count and Average Price by County
-- Skill: GROUP BY, aggregation, ORDER BY, FORMAT
-- Insight: Which counties have the highest volume and value?
-- ============================================================

SELECT
    county,
    COUNT(*)                                    AS total_sales,
    ROUND(AVG(price), 0)                        AS avg_price,
    ROUND(MIN(price), 0)                        AS min_price,
    ROUND(MAX(price), 0)                        AS max_price,
    ROUND(SUM(price) / 1000000.0, 2)           AS total_value_millions
FROM property_sales
WHERE not_full_market_price = 'No'
GROUP BY county
ORDER BY total_sales DESC;
