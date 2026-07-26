-- ============================================================
-- Query 09: Properties Sold Above €500k — County Breakdown
-- Skill: Filtering, percentage of total, conditional counting
-- Insight: Where is the luxury property market concentrated?
-- ============================================================

SELECT
    county,
    COUNT(*)                                                            AS total_sales,
    COUNT(CASE WHEN price >= 500000 THEN 1 END)                       AS sales_above_500k,
    ROUND(COUNT(CASE WHEN price >= 500000 THEN 1 END) * 100.0
          / COUNT(*), 1)                                               AS pct_above_500k,
    ROUND(AVG(CASE WHEN price >= 500000 THEN price END), 0)           AS avg_luxury_price
FROM property_sales
WHERE not_full_market_price = 'No'
GROUP BY county
HAVING total_sales > 100
ORDER BY pct_above_500k DESC;
