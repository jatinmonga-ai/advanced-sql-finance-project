-- Q1: Average Credit Score by Gender
SELECT id, gender,
ROUND(AVG(credit_score), 2) as avg_credit_score
FROM users
GROUP BY id, gender
ORDER BY avg_credit_score DESC;

-- Q2: Total and Average Transaction Amount by Province
SELECT merchant_state,
    COUNT(*) AS total_transactions,
    ROUND(SUM(amount), 2) AS total_spend,
    ROUND(AVG(amount), 2) AS avg_transaction
FROM transactions_clean
GROUP BY merchant_state
ORDER BY total_spend DESC;

-- Q3: Credit Utilization Rate by State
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

-- Q4: Total Spending by Card Brand
SELECT 
c.card_brand,
SUM(t.amount) AS total_spending,
COUNT(t.id) AS transactions_count
FROM transactions_clean t
JOIN cards c
ON t.card_id = c.id
GROUP BY c.card_brand
ORDER BY total_spending DESC;

-- Q5: Average Transaction Amount by MCC Category
SELECT
m.category,
ROUND(AVG((t.amount)), 2) AS average_transc,
COUNT(t.id) AS transc_count
FROM transactions_clean t
JOIN mcc_codes m
ON t.mcc = m.mcc
GROUP BY m.category
ORDER BY average_transc DESC;

-- Q6: Users with More Than 3 Credit Cards
SELECT
id, gender, yearly_income, credit_score, num_credit_cards
FROM users
WHERE num_credit_cards > 3
GROUP BY id, gender
ORDER BY num_credit_cards DESC;

-- Q7: Number of Transactions Per Month
SELECT  
DATE_TRUNC('month', date)::DATE AS month,
COUNT(*) AS transaction_count
FROM transactions_clean
GROUP BY month
ORDER BY month;

-- Q8: Total and Average Debt by Gender
SELECT gender,
ROUND(AVG(total_debt), 2) AS avg_debt,
ROUND(SUM(total_debt), 2) AS total_debt,
COUNT(*) AS user_count
FROM users
GROUP BY gender
ORDER BY avg_debt DESC;

