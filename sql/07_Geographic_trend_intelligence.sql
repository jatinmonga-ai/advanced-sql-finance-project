-- Q1: Month-over-Month Spending Growth (%)
WITH monthly_spend AS(
    SELECT
    DATE_TRUNC('month', date):: DATE AS month,
    SUM(amount) AS total_spending
    FROM transactions_clean
    GROUP BY month
)
SELECT 
month, total_spending,
ROUND(
    (total_spending - LAG(total_spending) OVER(ORDER BY month)) * 100 / 
    LAG(total_spending) OVER(ORDER BY month), 2
) AS mom_spending_perc
FROM monthly_spend;


-- Q2: Debt-to-Income Ratio Analysis (High Financial Stress)
SELECT
u.id, u.yearly_income, u.total_debt,
ROUND(u.total_debt/ NULLIF(u.yearly_income, 0), 2) AS debt_income_ratio,
CASE
    WHEN u.total_debt / NULLIF(u.yearly_income, 0) > 5.0 THEN 'Critical Risk'
    WHEN u.total_debt / NULLIF(u.yearly_income, 0) BETWEEN 3.0 AND 5.0 THEN 'High Risk'
    WHEN u.total_debt / NULLIF(u.yearly_income, 0) BETWEEN 2.0 AND 3.0 THEN 'Moderate Risk'
    ELSE 'Low Risk'
END AS financial_stress_level,
c.card_brand, c.credit_limit
FROM users u
JOIN cards c ON u.id = c.client_id
ORDER BY debt_income_ratio DESC;

-- Q3: Customers Spending Above Average
WITH customer_spend AS(
    SELECT
    client_id,
    SUM(amount) AS total_spend
    FROM transactions_clean
    GROUP BY client_id
)
SELECT
client_id, total_spend
FROM customer_spend
WHERE total_spend > (
    SELECT AVG(total_spend)
    FROM customer_spend
    )
ORDER BY total_spend DESC;

-- Q4: State Spending Leaderboard with Ranking
WITH state_spending AS(
SELECT
merchant_state,
SUM(amount) AS total_spending,
COUNT(*) AS total_transc
ROUND(AVG(amount), 2) AS avg_transc
FROM transactions_clean
GROUP BY merchant_state
)
SELECT * ,
RANK() OVER(ORDER BY total_spending DESC) AS spend_rank
DENSE_RANK () OVER(ORDER BY avg_transc DESC) AS avg_txn_rank
FROM state_spending
ORDER BY spend_rank;

-- Q5: High-Velocity Spending Detection
-- 5+ transactions in 10 minutes = fraud signal
WITH trasnc_window AS (
    SELECT
    id,card_id, client_id, date, amount,
    COUNT(*) OVER(
        PARTITION BY card_id
        ORDER BY date
        RANGE BETWEEN INTERVAL '10 minutes' PRECEDING AND CURRENT ROW
    ) AS transc_10_mins
    FROM transactions_clean
)
SELECT * FROM trasnc_window
WHERE transc_10_mins >= 5 
ORDER BY card_id, date;

-- Q6: Customer Lifetime Value (CLV) Quartiles
WITH clv AS(
    SELECT
      client_id, 
      COUNT(id) AS total_transc,
      SUM(amount) AS customer_spending,
      MIN(date) AS first_transc,
      MAX(date) AS last_transc
    FROM transactions_clean
    GROUP BY client_id
)
SELECT *,
NTILE(4) OVER(ORDER BY customer_spending DESC) AS clv_quartiles
FROM clv
ORDER BY customer_spending DESC;


-- Q7: Cards Expiring in Next 90 Days (Active Cards)
WITH ref_date AS (
    SELECT MAX(date) AS analysis_date
    FROM transactions_clean
)

SELECT
  c.client_id AS user_id,
  c.id AS card_id,
  c.card_brand,
  c.card_type,
  c.expires,
  (c.expires - r.analysis_date) AS days_until_expiry
FROM cards c
CROSS JOIN ref_date r
WHERE c.expires BETWEEN r.analysis_date
                    AND r.analysis_date + INTERVAL '90 days'
AND EXISTS (
    SELECT 1
    FROM transactions_clean t
    WHERE t.card_id = c.id
      AND t.date >= r.analysis_date - INTERVAL '6 months'
)
ORDER BY c.expires;

-- Q8: 3-Month Rolling Average Spend by State
WITH monthly_state AS (
     SELECT merchant_state,
            DATE_TRUNC('month', date) AS month,
            SUM(amount) AS monthly_spend
     FROM transactions
     GROUP BY merchant_state, month
 )
 SELECT *,
        ROUND(AVG(monthly_spend) OVER (
            PARTITION BY merchant_state
            ORDER BY month
            ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
        ), 2) AS rolling_3mo_avg
 FROM monthly_state
 ORDER BY merchant_state, month;
