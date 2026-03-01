-- FACT TABLE: TRANSACTIONS
-- Run in psql/ terminal
\copy (
    SELECT 
        id,
        date,
        client_id,
        card_id,
        amount,
        use_chip AS transaction_type,
        merchant_city,
        merchant_state,
        mcc
    FROM transactions_clean
)
TO 'path/fact_transactions.csv' -- Replace path with actual path 
DELIMITER ',' CSV HEADER;

-- DIMENSION: USERS
\copy (
    SELECT 
        id AS customer_id,
        current_age,
        gender,
        credit_score,
        yearly_income,
        total_debt,
        num_credit_cards
    FROM users
)
TO 'path/dim_users.csv' -- Replace path with actual path 
DELIMITER ',' CSV HEADER;

-- DIMENSION: CARDS
\copy (
    SELECT 
        id AS card_id,
        card_brand,
        card_type
    FROM cards
)
TO 'path/dim_cards.csv' -- Replace path with actual path 
DELIMITER ',' CSV HEADER;

-- DIMENSION: MCC

\copy (
    SELECT 
        mcc,
        category AS merchant_category
    FROM mcc_codes
)
TO 'path/dim_mcc.csv' -- Replace path with actual path 
DELIMITER ',' CSV HEADER;