-- ============================================================
-- Query 05: New vs Second-Hand Property Price Comparison
-- Skill: CASE WHEN, conditional aggregation, comparison
-- Insight: How much of a premium do new builds command?
-- ============================================================

SELECT
    county,
    ROUND(AVG(CASE WHEN description LIKE '%New%' THEN price END), 0)         AS avg_new_price,
    ROUND(AVG(CASE WHEN description LIKE '%Second%' THEN price END), 0)      AS avg_secondhand_price,
    COUNT(CASE WHEN description LIKE '%New%' THEN 1 END)                     AS new_count,
    COUNT(CASE WHEN description LIKE '%Second%' THEN 1 END)                  AS secondhand_count,
    ROUND(
        (AVG(CASE WHEN description LIKE '%New%' THEN price END) -
         AVG(CASE WHEN description LIKE '%Second%' THEN price END))
        / AVG(CASE WHEN description LIKE '%Second%' THEN price END) * 100
    , 1)                                                                      AS new_premium_pct
FROM property_sales
WHERE not_full_market_price = 'No'
GROUP BY county
HAVING new_count > 10 AND secondhand_count > 10
ORDER BY new_premium_pct DESC;
