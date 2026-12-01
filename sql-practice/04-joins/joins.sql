-- 04 · JOIN
-- JOIN links two tables on a shared key column, like looking up a phone number by name.
-- ON = the shared column. SELECT = what you want to see. JOIN goes right after FROM.

-- Q1. Show each trade with the trader's name instead of their id.
SELECT trades.trade_id, traders.trader_name, trades.symbol
FROM trades
JOIN traders ON trades.trader_id = traders.trader_id;

-- Q2. Show every trade made by someone on the FX Desk.
SELECT trades.trade_id, traders.trader_name, trades.symbol, trades.quantity
FROM trades
JOIN traders ON trades.trader_id = traders.trader_id
WHERE traders.desk = 'FX Desk';

-- Q3. How many trades did each trader make? Show names, most first.
--     JOIN + GROUP BY: group by the same column you show
SELECT traders.trader_name, COUNT(*) AS trade_count
FROM trades
JOIN traders ON trades.trader_id = traders.trader_id
GROUP BY traders.trader_name
ORDER BY COUNT(*) DESC;

-- Q4. Which desks have at least 4 trades?
SELECT traders.desk, COUNT(*) AS trade_count
FROM trades
JOIN traders ON trades.trader_id = traders.trader_id
GROUP BY traders.desk
HAVING COUNT(*) >= 4
ORDER BY COUNT(*) DESC;

-- Q5. Traders based in New York with rejected or unreported trades.
SELECT traders.trader_name, trades.trade_id, trades.status
FROM trades
JOIN traders ON trades.trader_id = traders.trader_id
WHERE traders.city = 'New York'
  AND (trades.status = 'REJECTED' OR trades.status IS NULL);
