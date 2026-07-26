-- ============================================================
-- Query 08: County Market Share of Total National Sales
-- Skill: Percentage calculation, subquery, ratio analysis
-- Insight: How is the Irish property market distributed by county?
-- ============================================================

SELECT
    county,
    COUNT(*)                                                AS county_sales,
    ROUND(SUM(price) / 1000000.0, 2)                      AS county_value_millions,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM property_sales
                               WHERE not_full_market_price = 'No'), 2) AS pct_of_national_volume,
    ROUND(SUM(price) * 100.0 / (SELECT SUM(price) FROM property_sales
                                  WHERE not_full_market_price = 'No'), 2) AS pct_of_national_value
FROM property_sales
WHERE not_full_market_price = 'No'
GROUP BY county
ORDER BY pct_of_national_value DESC;
