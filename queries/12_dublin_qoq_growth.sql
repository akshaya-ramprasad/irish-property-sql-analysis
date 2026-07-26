-- ============================================================
-- Query 12: Quarter-on-Quarter Price Growth in Dublin
-- Skill: CTE, LAG, quarter extraction, percentage change
-- Insight: How does Dublin property price growth track quarterly?
-- ============================================================

WITH quarterly AS (
    SELECT
        STRFTIME('%Y', date_of_sale)            AS sale_year,
        CASE
            WHEN STRFTIME('%m', date_of_sale) BETWEEN '01' AND '03' THEN 'Q1'
            WHEN STRFTIME('%m', date_of_sale) BETWEEN '04' AND '06' THEN 'Q2'
            WHEN STRFTIME('%m', date_of_sale) BETWEEN '07' AND '09' THEN 'Q3'
            ELSE 'Q4'
        END                                     AS quarter,
        ROUND(AVG(price), 0)                    AS avg_price,
        COUNT(*)                                AS transactions
    FROM property_sales
    WHERE county = 'Dublin'
        AND not_full_market_price = 'No'
    GROUP BY sale_year, quarter
)
SELECT
    sale_year || ' ' || quarter                 AS period,
    avg_price,
    transactions,
    LAG(avg_price) OVER (ORDER BY sale_year, quarter) AS prev_quarter_avg,
    ROUND(
        (avg_price - LAG(avg_price) OVER (ORDER BY sale_year, quarter))
        / LAG(avg_price) OVER (ORDER BY sale_year, quarter) * 100
    , 1)                                        AS qoq_change_pct
FROM quarterly
ORDER BY sale_year, quarter;
