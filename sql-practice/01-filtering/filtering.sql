-- 01 · Filtering with WHERE
-- Pattern: SELECT columns FROM table WHERE condition;
-- Every condition is a full sentence: column + operator + value.

-- Q1. Show every FX trade.
SELECT *
FROM trades
WHERE product_type = 'FX';

-- Q2. Show trades for the symbols AAPL or MSFT.
--     "X or Y" on the SAME column -> IN
SELECT trade_id, symbol, quantity
FROM trades
WHERE symbol IN ('AAPL', 'MSFT');

-- Q3. Show trades whose symbol starts with 'A'.
--     starts with -> LIKE 'A%'   (= does not understand wildcards)
SELECT trade_id, symbol
FROM trades
WHERE symbol LIKE 'A%';

-- Q4. Show trades whose status hasn't been reported yet.
--     missing -> IS NULL   (= NULL never matches anything)
SELECT trade_id, symbol, status
FROM trades
WHERE status IS NULL;

-- Q5. Show FX trades with a quantity of at least 300,000.
--     "at least" -> >=
SELECT trade_id, symbol, quantity
FROM trades
WHERE product_type = 'FX'
  AND quantity >= 300000;

-- Q6. Show trades that are either rejected OR still missing a status.
--     different conditions joined by OR: each side is a full sentence
SELECT trade_id, status
FROM trades
WHERE status = 'REJECTED'
   OR status IS NULL;
