-- Practice database: a made-up trading desk.
-- All names and numbers are fictional. Works in SQLite, MySQL and PostgreSQL.

CREATE TABLE traders (
    trader_id   INTEGER PRIMARY KEY,
    trader_name TEXT NOT NULL,
    desk        TEXT NOT NULL,
    city        TEXT
);

CREATE TABLE trades (
    trade_id     INTEGER PRIMARY KEY,
    trader_id    INTEGER NOT NULL,
    product_type TEXT NOT NULL,      -- FX, Equity, Bond
    symbol       TEXT NOT NULL,
    quantity     INTEGER NOT NULL,
    price        DECIMAL(10,2) NOT NULL,
    trade_date   DATE NOT NULL,
    status       TEXT,               -- FILLED, PENDING, REJECTED, or NULL if not reported yet
    FOREIGN KEY (trader_id) REFERENCES traders(trader_id)
);

INSERT INTO traders VALUES
 (1, 'Alex',   'FX Desk',     'New York'),
 (2, 'Maria',  'Equity Desk', 'New York'),
 (3, 'Kenji',  'FX Desk',     'Tokyo'),
 (4, 'Priya',  'Bond Desk',   'London'),
 (5, 'Andre',  'Equity Desk', 'New York'),
 (6, 'Olivia', 'Bond Desk',   'London');

INSERT INTO trades VALUES
 (101, 1, 'FX',     'EURUSD',  500000, 1.08,   '2026-11-02', 'FILLED'),
 (102, 1, 'FX',     'USDJPY',  250000, 151.20, '2026-11-02', 'FILLED'),
 (103, 2, 'Equity', 'AAPL',       300, 228.50, '2026-11-02', 'FILLED'),
 (104, 3, 'FX',     'USDJPY',  750000, 151.35, '2026-11-03', 'PENDING'),
 (105, 4, 'Bond',   'UST10Y',    1000, 98.75,  '2026-11-03', 'FILLED'),
 (106, 2, 'Equity', 'MSFT',       150, 415.10, '2026-11-03', 'REJECTED'),
 (107, 5, 'Equity', 'AMZN',       200, 201.40, '2026-11-04', 'FILLED'),
 (108, 1, 'FX',     'GBPUSD',  400000, 1.27,   '2026-11-04', NULL),
 (109, 3, 'FX',     'EURJPY',  300000, 163.80, '2026-11-04', 'FILLED'),
 (110, 6, 'Bond',   'UST2Y',     2000, 99.40,  '2026-11-05', 'FILLED'),
 (111, 2, 'Equity', 'AAPL',       500, 229.10, '2026-11-05', 'FILLED'),
 (112, 1, 'FX',     'EURUSD',  150000, 1.09,   '2026-11-05', 'FILLED'),
 (113, 5, 'Equity', 'ADBE',       100, 520.00, '2026-11-06', 'PENDING'),
 (114, 4, 'Bond',   'UST30Y',     500, 95.20,  '2026-11-06', NULL),
 (115, 2, 'Equity', 'AMD',        400, 140.25, '2026-11-06', 'FILLED'),
 (116, 1, 'FX',     'AUDUSD',  200000, 0.65,   '2026-11-07', 'REJECTED');
