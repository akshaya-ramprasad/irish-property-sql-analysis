-- ============================================================
-- Query 11: Price Band Distribution Nationally
-- Skill: CASE WHEN bucketing, distribution analysis
-- Insight: How are Irish property prices distributed across bands?
-- ============================================================

SELECT
    CASE
        WHEN price < 100000                     THEN 'Under €100k'
        WHEN price BETWEEN 100000 AND 199999    THEN '€100k - €200k'
        WHEN price BETWEEN 200000 AND 299999    THEN '€200k - €300k'
        WHEN price BETWEEN 300000 AND 399999    THEN '€300k - €400k'
        WHEN price BETWEEN 400000 AND 499999    THEN '€400k - €500k'
        WHEN price BETWEEN 500000 AND 749999    THEN '€500k - €750k'
        WHEN price BETWEEN 750000 AND 999999    THEN '€750k - €1m'
        ELSE 'Over €1m'
    END                                         AS price_band,
    COUNT(*)                                    AS transaction_count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM property_sales
                               WHERE not_full_market_price = 'No'), 1) AS pct_of_total,
    ROUND(AVG(price), 0)                        AS avg_price_in_band
FROM property_sales
WHERE not_full_market_price = 'No'
GROUP BY price_band
ORDER BY MIN(price);
