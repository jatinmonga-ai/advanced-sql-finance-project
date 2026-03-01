-- CASE 2: EXECUTIVE RISK BRIEF GENERATOR

-- Query A: Month-over-Month Growth
-- Run this in psql
\copy (
    WITH monthly_spend AS (
        SELECT DATE_TRUNC('month', date) AS month,
               SUM(amount) AS total_spend
        FROM transactions_clean
        GROUP BY month
    )
    SELECT month,
           total_spend,
           ROUND(
               (total_spend - LAG(total_spend) OVER (ORDER BY month))
               * 100.0 /
               LAG(total_spend) OVER (ORDER BY month),
           2) AS mom_growth_pct
    FROM monthly_spend
    ORDER BY month DESC
    LIMIT 12
) TO '/path/to/mom_growth.csv' DELIMITER ',' CSV HEADER;


-- Query B: State Risk Leaderboard 
\copy (
    WITH ref_date AS (
    SELECT MAX(date) AS analysis_date
    FROM transactions_clean
)
SELECT
    t.merchant_state,
    COUNT(*) AS total_txns,
    ROUND(SUM(t.amount), 2) AS total_spend,
    ROUND(AVG(t.amount), 2) AS avg_txn
FROM transactions_clean t
CROSS JOIN ref_date r
WHERE t.date BETWEEN r.analysis_date - INTERVAL '30 days'
                 AND r.analysis_date
GROUP BY t.merchant_state
ORDER BY total_spend DESC
LIMIT 10;
) TO '/path/to/state_leaderboard.csv' DELIMITER ',' CSV HEADER;


-- Query C: Customer Lifetime Value
\copy (
    WITH clv AS (
        SELECT client_id,
               COUNT(*) AS total_txns,
               SUM(amount) AS lifetime_spend,
               NTILE(4) OVER (ORDER BY SUM(amount) DESC) AS clv_quartile
        FROM transactions_clean
        GROUP BY client_id
    )
    SELECT clv_quartile,
           COUNT(*) AS customers_in_quartile,
           ROUND(AVG(lifetime_spend), 2) AS avg_lifetime_spend,
           ROUND(SUM(lifetime_spend), 2) AS total_revenue
    FROM clv
    GROUP BY clv_quartile
    ORDER BY clv_quartile
) TO '/path/to/clv_quartiles.csv' DELIMITER ',' CSV HEADER;

