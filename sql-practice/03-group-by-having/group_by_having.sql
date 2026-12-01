-- 03 · GROUP BY and HAVING
-- Think of piles: GROUP BY makes one pile per value, COUNT(*) counts each pile.
-- Rule: every SELECT column that isn't inside COUNT()/SUM()/AVG() goes in GROUP BY.
-- WHERE filters rows BEFORE grouping. HAVING filters piles AFTER counting.
-- COUNT never goes in WHERE.

-- Q1. How many trades does each product type have?
SELECT product_type, COUNT(*) AS trade_count
FROM trades
GROUP BY product_type;

-- Q2. How many trades per trader (by id), most trades first?
SELECT trader_id, COUNT(*) AS trade_count
FROM trades
GROUP BY trader_id
ORDER BY COUNT(*) DESC;

-- Q3. Which traders have more than 3 trades?
--     "only groups with" -> HAVING
SELECT trader_id, COUNT(*) AS trade_count
FROM trades
GROUP BY trader_id
HAVING COUNT(*) > 3;

-- Q4. Total quantity per product type, only counting FILLED trades.
--     WHERE first (rows), then GROUP BY (piles)
SELECT product_type, SUM(quantity) AS total_quantity
FROM trades
WHERE status = 'FILLED'
GROUP BY product_type;

-- Q5. Average price per symbol for equities, only symbols traded at least twice.
SELECT symbol, AVG(price) AS avg_price, COUNT(*) AS times_traded
FROM trades
WHERE product_type = 'Equity'
GROUP BY symbol
HAVING COUNT(*) >= 2;

-- Q6. Count trades per product type AND status (combination piles).
SELECT product_type, status, COUNT(*) AS trade_count
FROM trades
GROUP BY product_type, status
ORDER BY product_type, status;
