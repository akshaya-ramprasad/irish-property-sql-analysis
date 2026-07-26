-- ============================================================
-- Query 02: Year-on-Year Transaction Volume
-- Skill: Date extraction, GROUP BY, time-series analysis
-- Insight: How has market activity changed year by year?
-- ============================================================

SELECT
    STRFTIME('%Y', date_of_sale)                AS sale_year,
    COUNT(*)                                    AS total_transactions,
    ROUND(AVG(price), 0)                        AS avg_price,
    ROUND(SUM(price) / 1000000.0, 2)           AS total_value_millions
FROM property_sales
WHERE not_full_market_price = 'No'
GROUP BY STRFTIME('%Y', date_of_sale)
ORDER BY sale_year;
