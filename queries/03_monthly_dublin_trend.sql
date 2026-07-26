-- ============================================================
-- Query 03: Monthly Price Trend for Dublin (2022-2024)
-- Skill: Date filtering, time-series, multi-condition WHERE
-- Insight: How do Dublin prices move month by month?
-- ============================================================

SELECT
    STRFTIME('%Y-%m', date_of_sale)             AS sale_month,
    COUNT(*)                                    AS transactions,
    ROUND(AVG(price), 0)                        AS avg_price,
    ROUND(MIN(price), 0)                        AS min_price,
    ROUND(MAX(price), 0)                        AS max_price
FROM property_sales
WHERE county = 'Dublin'
    AND not_full_market_price = 'No'
    AND date_of_sale >= '2022-01-01'
ORDER BY sale_month;
