-- ============================================================
-- Query 10: Rank Counties by Average Price Using DENSE_RANK
-- Skill: DENSE_RANK window function, ranking analysis
-- Insight: Full ranking of all counties by average property price
-- ============================================================

SELECT
    DENSE_RANK() OVER (ORDER BY AVG(price) DESC)    AS price_rank,
    county,
    COUNT(*)                                        AS total_sales,
    ROUND(AVG(price), 0)                            AS avg_price,
    ROUND(MIN(price), 0)                            AS min_price,
    ROUND(MAX(price), 0)                            AS max_price
FROM property_sales
WHERE not_full_market_price = 'No'
GROUP BY county
ORDER BY price_rank;
