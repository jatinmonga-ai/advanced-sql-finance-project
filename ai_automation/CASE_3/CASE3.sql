-- Q1: Credit Utilization Rate by State
SELECT
t.merchant_state,
COUNT(DISTINCT c.id) AS total_card_used,
ROUND(AVG(c.credit_limit), 2) AS avg_credit_limit,
ROUND(SUM(t.amount), 2) AS total_spend,
ROUND(SUM(t.amount)/ NULLIF(SUM(c.credit_limit), 0) * 100, 2) AS utilization_rate_perc
FROM transactions_clean t
JOIN cards c 
ON t.card_id = c.id
GROUP BY t.merchant_state
ORDER BY utilization_rate_perc DESC;

-- Q2:
SELECT 
    m.category,
    COUNT(t.id) AS total_transc,
    ROUND(AVG(t.amount), 2) AS avg_transc,
    ROUND(SUM(t.amount), 2) AS total_spend
FROM transactions_clean t
JOIN mcc_codes m ON t.mcc = m.mcc
GROUP BY m.category
ORDER BY total_spend DESC
LIMIT 5;