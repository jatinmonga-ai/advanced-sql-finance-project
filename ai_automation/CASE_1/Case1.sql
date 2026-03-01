--CASE 1: AUTOMATED FRAUD INVESTIGATION SUMMARY
-- Run this query in psql
\copy (
    WITH card_stats AS (
        SELECT 
            t.id,
            t.card_id,
            t.client_id,
            t.date,
            t.amount,
            t.merchant_city,
            t.merchant_state,
            AVG(t.amount) OVER (PARTITION BY t.card_id) AS card_avg_amount
        FROM transactions_clean t
    )
    SELECT 
        id AS transaction_id,
        card_id,
        client_id,
        date,
        amount,
        merchant_city,
        merchant_state,
        ROUND(card_avg_amount, 2) AS card_avg_amount,
        CASE
            WHEN amount > 3 * card_avg_amount THEN 'SUSPICIOUS'
            ELSE 'NORMAL'
        END AS fraud_flag,
        ROUND(amount / NULLIF(card_avg_amount, 0), 2) AS spike_multiplier
    FROM card_stats
    WHERE amount > 3 * card_avg_amount
    ORDER BY spike_multiplier DESC
    LIMIT 100
)
TO 'path/suspicious_transactions.csv' -- Replace with your own path
CSV HEADER;

DROP TABLE IF EXISTS fraud_alerts;

CREATE TABLE fraud_summary (
    transaction_id BIGINT,
    card_id INT,
    amount NUMERIC,
    card_avg NUMERIC,
    spike NUMERIC,
    risk_level TEXT,
    explanation TEXT,
    recommended_action TEXT
);

--Import 
-- Use psql
-\copy fraud_summary FROM 'path/suspicious_transactions_summary.csv' WITH (FORMAT CSV, HEADER TRUE); -- Replace path with your own path

SELECT * FROM fraud_summary;

