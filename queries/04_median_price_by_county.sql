-- ============================================================
-- Query 04: Median Price by County (Top 10 Most Expensive)
-- Skill: Subquery, median calculation, ranking
-- Insight: Which counties have the highest median property price?
-- ============================================================

WITH ranked_prices AS (
    SELECT
        county,
        price,
        ROW_NUMBER() OVER (PARTITION BY county ORDER BY price) AS row_num,
        COUNT(*) OVER (PARTITION BY county)                    AS total_rows
    FROM property_sales
    WHERE not_full_market_price = 'No'
),
medians AS (
    SELECT
        county,
        ROUND(AVG(price), 0) AS median_price
    FROM ranked_prices
    WHERE row_num IN (
        (total_rows + 1) / 2,
        (total_rows + 2) / 2
    )
    GROUP BY county
)
SELECT
    county,
    median_price
FROM medians
ORDER BY median_price DESC
LIMIT 10;
