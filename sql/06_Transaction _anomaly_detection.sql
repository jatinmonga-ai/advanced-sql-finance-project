-- Q1: Risk Segmentation by Credit Score
SELECT
id, credit_score,
CASE
   WHEN credit_score < 550 THEN 'High Risk'
   WHEN credit_score > 550 AND credit_score < 750 THEN 'Medium Risk'
   ELSE 'Low Risk'
END AS risk_segment
FROM users
ORDER BY credit_score ;

-- Q2: Monthly Spending Trend 
SELECT
DATE_TRUNC('month', date)::DATE AS month,
SUM(amount) AS total_spending
FROM transactions_clean
GROUP BY month
ORDER BY month;

-- Q3: Running (Cumulative) Spend Per Card
SELECT
card_id, date, amount,
SUM(amount) OVER(
   PARTITION BY card_id
   ORDER BY date
) AS cumulative_spending
FROM transactions_clean;

-- Q4: Top 3 Customers per Province by Spend
SELECT * FROM (
   SELECT
   merchant_state, client_id, 
   SUM(amount) AS total_spend,
   ROW_NUMBER() OVER(
      PARTITION BY merchant_state
      ORDER BY SUM(amount) DESC
   ) AS rn
   FROM transactions_clean
   GROUP BY merchant_state, client_id
) ranked
WHERE rn <= 3;

-- Q5: Spending Compared to Previous Transaction (LAG)
-- See how each transaction compares to the prior one per card
SELECT 
   card_id,
   date,
   amount,
   LAG(amount) OVER(
      PARTITION BY card_id ORDER BY date
   ) AS prev_amount,
   amount - LAG(amount) OVER(
      PARTITION BY card_id ORDER BY date
   ) AS amount_change
FROM transactions_clean;

-- Q6: Rank Users by Income Within Credit Score Tier
SELECT
  id, gender, yearly_income, credit_score,
    CASE
      WHEN credit_score <= 550 THEN 'High Risk'
      WHEN credit_score <= 750 and credit_score > 550 THEN 'Medium Risk'
      ELSE 'Low Risk'
    END AS risk_tier,
   RANK() OVER(
      PARTITION BY
        CASE
         WHEN credit_score <= 550 THEN 'High Risk'
         WHEN credit_score <= 750 and credit_score > 550 THEN 'Medium Risk'
         ELSE 'Low Risk'
      END 
   ORDER BY yearly_income DESC   
   ) AS income_rank
FROM users;     

-- Q7: Flag Suspicious Transactions (Amount > 3× Card Avg)
SELECT
card_id, date, amount,
ROUND(AVG(amount) OVER(PARTITION BY card_id), 2) AS card_avg,
CASE
  WHEN amount > 3 * AVG(amount) OVER(PARTITION BY card_id) THEN 'Suspicious'
  ELSE 'Normal'
END AS flag
FROM transactions_clean;  

-- Q8: Days Since Last Transaction Per Card (DATEDIFF)
SELECT
card_id, date,
LAG(date) OVER(
   PARTITION BY card_id
   ORDER BY date
) AS previous_date,
EXTRACT(DAY FROM 
   date - LAG(date) OVER(
   PARTITION BY card_id
   ORDER BY date
) 
) AS days_since_last_transc
FROM transactions_clean;