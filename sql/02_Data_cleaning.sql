SELECT COUNT(*) FROM users
WHERE current_age IS NULL
   OR retirement_age IS NULL
   OR gender IS NULL
   OR per_capita_income IS NULL
   OR yearly_income IS NULL
   OR total_debt IS NULL
   OR credit_score IS NULL
   OR num_credit_cards IS NULL;

SELECT COUNT(*) FROM cards
WHERE id IS NULL
   OR client_id IS NULL
   OR card_brand IS NULL
   OR card_type IS NULL
   OR card_number IS NULL
   OR expires IS NULL
   OR cvv IS NULL
   OR has_chip IS NULL
   OR num_cards_issued IS NULL
   OR credit_limit IS NULL
   OR acct_open_date IS NULL
   OR year_pin_last_changed IS NULL
   OR card_on_dark_web IS NULL;

SELECT COUNT(*) FROM transactions
WHERE id IS NULL
   OR date IS NULL
   OR client_id IS NULL
   OR card_id IS NULL
   OR amount IS NULL
   OR use_chip IS NULL
   OR merchant_id IS NULL
   OR merchant_city IS NULL
   OR merchant_state IS NULL
   OR zip IS NULL
   OR mcc IS NULL;

DROP TABLE IF EXISTS transactions_clean ;

CREATE TABLE transactions_clean AS
   SELECT * FROM transactions
   WHERE 
   merchant_state IS NOT NULL
   AND zip IS NOT NULL;

