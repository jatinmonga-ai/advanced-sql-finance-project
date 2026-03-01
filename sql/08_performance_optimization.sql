-- Drop all indexes that were created on wrong table
DROP INDEX IF EXISTS idx_users_credit_score;
DROP INDEX IF EXISTS idx_transactions_date;
DROP INDEX IF EXISTS idx_transactions_state;
DROP INDEX IF EXISTS idx_transactions_card;
DROP INDEX IF EXISTS idx_transactions_client;
DROP INDEX IF EXISTS idx_transactions_chip;
DROP INDEX IF EXISTS idx_transactions_mcc;
DROP INDEX IF EXISTS idx_transactions_date_state;

-- Index 1: Credit score analysis
CREATE INDEX idx_users_credit_score 
ON users(credit_score);

-- Index 2: Transaction date filtering
CREATE INDEX idx_transactions_date 
ON transactions_clean(date);

-- Index 3: Geographic analysis
CREATE INDEX idx_transactions_state 
ON transactions_clean(merchant_state);

-- Index 4: Card-level aggregations
CREATE INDEX idx_transactions_card 
ON transactions_clean(card_id);

-- Index 5: Customer-level analysis
CREATE INDEX idx_transactions_client 
ON transactions_clean(client_id);

-- Index 6: Transaction type filtering
CREATE INDEX idx_transactions_chip 
ON transactions_clean(use_chip);

-- Index 7: Merchant category analysis
CREATE INDEX idx_transactions_mcc 
ON transactions_clean(mcc);

-- Index 8: Composite (date + state)
CREATE INDEX idx_transactions_date_state 
ON transactions_clean(date, merchant_state);

-- Verify indexes were created
SELECT 
    schemaname,
    tablename,
    indexname,
    indexdef
FROM pg_indexes
WHERE schemaname = 'public'
ORDER BY tablename, indexname;