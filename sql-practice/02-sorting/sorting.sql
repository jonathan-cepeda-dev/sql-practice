-- 02 · Sorting, DISTINCT and LIMIT
-- ASC = A to Z / smallest first.  DESC = Z to A / largest first.
-- ORDER BY always needs a column.

-- Q1. Show all trades, largest quantity first.
SELECT trade_id, symbol, quantity
FROM trades
ORDER BY quantity DESC;

-- Q2. List each symbol that was traded, only once, A to Z.
--     "only once" / "no duplicates" -> DISTINCT
SELECT DISTINCT symbol
FROM trades
ORDER BY symbol ASC;

-- Q3. Show the 3 most expensive equity trades by price.
SELECT trade_id, symbol, price
FROM trades
WHERE product_type = 'Equity'
ORDER BY price DESC
LIMIT 3;

-- Q4. Show filled trades whose symbol contains 'USD', newest first.
--     contains -> LIKE '%USD%'
SELECT trade_id, symbol, trade_date
FROM trades
WHERE status = 'FILLED'
  AND symbol LIKE '%USD%'
ORDER BY trade_date DESC;
