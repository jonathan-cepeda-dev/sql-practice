-- 05: LEFT JOIN and finding what's missing (Dec 10, 2026)
-- Practice data: schema/setup.sql (fictional trading desk), plus one trader with no trades:
INSERT INTO traders VALUES (7, 'Sam', 'Equity Desk', 'Chicago');

-- JOIN keeps only rows that match in both tables.
-- LEFT JOIN keeps every row from the left table; where there's no match,
-- the right table's columns come back as NULL. That's how you find gaps.

-- 1. Traders with no trades (the reconciliation pattern)
SELECT trader_name, desk
FROM traders
LEFT JOIN trades ON traders.trader_id = trades.trader_id
WHERE trades.trade_id IS NULL;
-- Result: Sam | Equity Desk

-- 2. Same, with city, sorted A to Z
SELECT trader_name, desk, city
FROM traders
LEFT JOIN trades ON traders.trader_id = trades.trader_id
WHERE trades.trade_id IS NULL      -- NOT trades.status IS NULL (see note)
ORDER BY trader_name ASC;
-- Note: status IS NULL also catches traders whose real trades have a blank status
-- (Alex #108, Priya #114). After a LEFT JOIN, check a column that is never empty
-- on a real row, like the ID.

-- 3. Real-world: which desks have rejected or unreported trades, worst first
SELECT traders.desk, COUNT(*) AS problem_trades
FROM traders
JOIN trades ON traders.trader_id = trades.trader_id
WHERE trades.status = 'REJECTED' OR trades.status IS NULL
GROUP BY traders.desk
ORDER BY problem_trades DESC;
-- Result: FX Desk 2, Equity Desk 1, Bond Desk 1
