-- ============================================================
-- Query 07: Running Total of National Sales Value by Month
-- Skill: SUM OVER cumulative window function
-- Insight: How does cumulative market value build through the year?
-- ============================================================

WITH monthly_sales AS (
    SELECT
        STRFTIME('%Y-%m', date_of_sale)         AS sale_month,
        COUNT(*)                                AS monthly_transactions,
        ROUND(SUM(price) / 1000000.0, 2)       AS monthly_value_millions
    FROM property_sales
    WHERE not_full_market_price = 'No'
        AND date_of_sale >= '2023-01-01'
        AND date_of_sale < '2025-01-01'
    GROUP BY STRFTIME('%Y-%m', date_of_sale)
)
SELECT
    sale_month,
    monthly_transactions,
    monthly_value_millions,
    SUM(monthly_value_millions) OVER (
        ORDER BY sale_month
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS cumulative_value_millions
FROM monthly_sales
ORDER BY sale_month;
