-- ============================================================
-- Query 15: Executive Summary — Key National Metrics
-- Skill: CTE chaining, multiple aggregations, single-query report
-- Insight: Complete national market overview in one query
-- ============================================================

WITH national_stats AS (
    SELECT
        COUNT(*)                                AS total_transactions,
        ROUND(AVG(price), 0)                    AS national_avg_price,
        ROUND(SUM(price) / 1000000000.0, 2)    AS total_market_value_billions,
        ROUND(MIN(price), 0)                    AS lowest_price,
        ROUND(MAX(price), 0)                    AS highest_price
    FROM property_sales
    WHERE not_full_market_price = 'No'
),
dublin_stats AS (
    SELECT
        COUNT(*)                                AS dublin_transactions,
        ROUND(AVG(price), 0)                    AS dublin_avg_price
    FROM property_sales
    WHERE county = 'Dublin'
        AND not_full_market_price = 'No'
),
new_build_stats AS (
    SELECT
        COUNT(*)                                AS new_build_count,
        ROUND(AVG(price), 0)                    AS new_build_avg_price
    FROM property_sales
    WHERE description LIKE '%New%'
        AND not_full_market_price = 'No'
),
luxury_stats AS (
    SELECT
        COUNT(*)                                AS luxury_count
    FROM property_sales
    WHERE price >= 1000000
        AND not_full_market_price = 'No'
)
SELECT
    n.total_transactions,
    n.national_avg_price,
    n.total_market_value_billions,
    n.lowest_price,
    n.highest_price,
    d.dublin_transactions,
    d.dublin_avg_price,
    ROUND(d.dublin_transactions * 100.0 / n.total_transactions, 1)     AS dublin_market_share_pct,
    nb.new_build_count,
    nb.new_build_avg_price,
    l.luxury_count,
    ROUND(l.luxury_count * 100.0 / n.total_transactions, 2)            AS luxury_market_pct
FROM national_stats n, dublin_stats d, new_build_stats nb, luxury_stats l;
