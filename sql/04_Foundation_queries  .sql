-- Q1: Total users in the system
SELECT COUNT(*) AS total_users
FROM users;

-- Q2: Users with Credit Score Above 750
SELECT id, credit_score
FROM users
WHERE credit_score> 750
ORDER BY credit_score DESC;

-- Q3: Transactions above 1000
SELECT id, amount
FROM transactions_clean
WHERE amount > 1000
ORDER BY amount DESC;

-- Q4: Distinct Merchant Provinces
SELECT DISTINCT merchant_state
FROM transactions_clean;

-- Q5: Users Born in the 1980s
SELECT id, gender, birth_year
FROM users
WHERE birth_year = 1980
ORDER BY id;

-- Q6: Top 10 Highest Spending Transactions
SELECT id, client_id, 
DATE(date), 
amount, merchant_city
FROM transactions_clean
ORDER BY amount DESC LIMIT 10;

-- Q7: Cards Issued by Visa
SELECT id, client_id, card_brand, card_type, credit_limit
FROM cards
WHERE card_brand= 'Visa'
ORDER BY credit_limit DESC;

-- Q8: Users with No Debt
SELECT id, gender, current_age, total_debt
FROM users
WHERE total_debt= 0
ORDER BY current_age; 

-- Q9: Transactions in California
SELECT id, client_id, amount, merchant_city, merchant_state
FROM transactions_clean
WHERE merchant_state = 'CA'
ORDER BY amount DESC;

-- Q10: Count Cards That Have a Chip
SELECT id, client_id, card_brand, card_type, has_chip
FROM cards
WHERE has_chip = TRUE;
