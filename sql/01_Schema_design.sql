DROP TABLE IF EXISTS users,cards, transactions, mcc_raw, fraud_raw ;

CREATE TABLE users (
    id INT PRIMARY KEY,
    current_age INT,
    retirement_age INT,
    birth_year INT,
    birth_month INT,
    gender VARCHAR(20),

    address TEXT,
    latitude DECIMAL(10,6),
    longitude DECIMAL(10,6),
    per_capita_income TEXT,
    yearly_income TEXT,
    total_debt TEXT,
    credit_score INT,
    num_credit_cards INT
);

--Import 
-- \copy users FROM 'C:/Users/Dell/Desktop/github projects/advanced-sql-finance-project/data/raw/users_data.csv' DELIMITER ',' CSV HEADER;

UPDATE users
SET 
    per_capita_income = REPLACE(per_capita_income, '$', ''),
    yearly_income = REPLACE(yearly_income, '$', ''),
    total_debt = REPLACE(total_debt, '$', '');

ALTER TABLE users
ALTER COLUMN per_capita_income TYPE NUMERIC(15,2)
USING per_capita_income::NUMERIC,
ALTER COLUMN yearly_income TYPE NUMERIC(15,2)
USING yearly_income::NUMERIC,
ALTER COLUMN total_debt TYPE NUMERIC(15,2)
USING total_debt::NUMERIC;


CREATE TABLE cards (
    id INT PRIMARY KEY,
    client_id INT REFERENCES users(id),
    card_brand VARCHAR(30),
    card_type VARCHAR(30),
    card_number TEXT,
    expires TEXT,
    cvv INT,
    has_chip BOOLEAN,
    num_cards_issued INT,
    credit_limit TEXT,
    acct_open_date TEXT,
    year_pin_last_changed INT,
    card_on_dark_web BOOLEAN
);

--Import
-- \copy cards FROM 'C:/Users/Dell/Desktop/github projects/advanced-sql-finance-project/data/raw/cards_data.csv' DELIMITER ',' CSV HEADER;

UPDATE cards
SET 
    credit_limit = REPLACE(credit_limit, '$', '');

-- Convert to correct data types
ALTER TABLE cards
ALTER COLUMN credit_limit TYPE NUMERIC(15,2)
USING credit_limit::NUMERIC,
ALTER COLUMN expires TYPE DATE
USING TO_DATE(expires, 'MM/YYYY'),
ALTER COLUMN acct_open_date TYPE DATE
USING TO_DATE(acct_open_date, 'MM/YYYY');


DROP TABLE IF EXISTS transactions;

CREATE TABLE transactions (
    id INT PRIMARY KEY,
    date TIMESTAMP,
    client_id INT REFERENCES users(id),
    card_id INT REFERENCES cards(id),
    amount TEXT,
    use_chip TEXT,
    merchant_id INT,
    merchant_city VARCHAR(100),
    merchant_state VARCHAR(100),
    zip TEXT,
    mcc INT,
    errors TEXT
);

--Import
-- \copy transactions FROM 'C:/Users/Dell/Desktop/github projects/advanced-sql-finance-project/data/raw/transactions_sample.csv' DELIMITER ',' CSV HEADER;

UPDATE transactions
SET amount = REPLACE(amount, '$', '');

-- Convert to numeric
ALTER TABLE transactions
ALTER COLUMN amount TYPE NUMERIC(15,2)
USING amount::NUMERIC;


SELECT * FROM users LIMIT 25;

SELECT * FROM cards LIMIT 25;

SELECT * FROM  transactions LIMIT 25;