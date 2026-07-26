-- ============================================================
-- Query 06: Year-over-Year Average Price Change per County
-- Skill: LAG window function, percentage change calculation
-- Insight: Which counties are seeing the fastest price growth?
-- ============================================================

WITH yearly_avg AS (
    SELECT
        county,
        STRFTIME('%Y', date_of_sale)    AS sale_year,
        ROUND(AVG(price), 0)            AS avg_price,
        COUNT(*)                        AS transaction_count
    FROM property_sales
    WHERE not_full_market_price = 'No'
    GROUP BY county, STRFTIME('%Y', date_of_sale)
)
SELECT
    county,
    sale_year,
    avg_price,
    LAG(avg_price) OVER (PARTITION BY county ORDER BY sale_year) AS prev_year_avg,
    ROUND(
        (avg_price - LAG(avg_price) OVER (PARTITION BY county ORDER BY sale_year))
        / LAG(avg_price) OVER (PARTITION BY county ORDER BY sale_year) * 100
    , 1) AS yoy_change_pct,
    transaction_count
FROM yearly_avg
ORDER BY county, sale_year;
