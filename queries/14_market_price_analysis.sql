-- ============================================================
-- Query 14: Full Market vs Non-Full Market Price Analysis
-- Skill: Multi-condition filtering, comparative analysis
-- Insight: How do distressed or non-market sales compare to open market?
-- ============================================================

SELECT
    county,
    COUNT(CASE WHEN not_full_market_price = 'No' THEN 1 END)           AS full_market_sales,
    COUNT(CASE WHEN not_full_market_price = 'Yes' THEN 1 END)          AS non_market_sales,
    ROUND(AVG(CASE WHEN not_full_market_price = 'No' THEN price END), 0)  AS avg_full_market_price,
    ROUND(AVG(CASE WHEN not_full_market_price = 'Yes' THEN price END), 0) AS avg_non_market_price,
    ROUND(
        (AVG(CASE WHEN not_full_market_price = 'No' THEN price END) -
         AVG(CASE WHEN not_full_market_price = 'Yes' THEN price END))
        / AVG(CASE WHEN not_full_market_price = 'No' THEN price END) * 100
    , 1)                                                                AS market_premium_pct
FROM property_sales
GROUP BY county
HAVING full_market_sales > 50 AND non_market_sales > 10
ORDER BY market_premium_pct DESC;
