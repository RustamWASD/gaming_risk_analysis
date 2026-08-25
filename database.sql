
-- Gaming Risk Analysis

-- 1. TABLES

-- Players table
CREATE TABLE players (
    player_id INTEGER,
    name TEXT,
    country TEXT,
    registration_date TEXT
);

-- Transactions table
CREATE TABLE transactions (
    transaction_id INTEGER,
    player_id INTEGER,
    type TEXT,
    amount REAL,
    transaction_date TEXT
);

-- Bets table
CREATE TABLE bets (
    bet_id INTEGER,
    player_id INTEGER,
    game TEXT,
    bet_amount REAL,
    win_amount REAL,
    bet_date TEXT
);

-- 2. DATA

-- Players data
INSERT INTO players (player_id, name, country, registration_date)
VALUES 
(1, 'Alex', 'Latvia', '2026-01-10'),
(2, 'John', 'UK', '2026-02-15'),
(3, 'Mike', 'Latvia', '2026-03-01'),
(4, 'Daniel', 'Germany', '2026-01-22'),
(5, 'Robert', 'UK', '2026-02-20'),
(6, 'Emma', 'Germany', '2026-04-05'),
(7, 'Liam', 'UK', '2026-05-12'),
(8, 'Sofia', 'Latvia', '2026-05-18');

-- Transactions data
INSERT INTO transactions (transaction_id, player_id, type, amount, transaction_date)
VALUES
(1, 1, 'deposit', 100, '2026-06-01'),
(2, 1, 'deposit', 150, '2026-06-05'),
(3, 1, 'withdrawal', 80, '2026-06-10'),

(4, 2, 'deposit', 500, '2026-06-02'),
(5, 2, 'deposit', 700, '2026-06-03'),
(6, 2, 'withdrawal', 400, '2026-06-08'),

(7, 3, 'deposit', 50, '2026-06-04'),
(8, 3, 'withdrawal', 30, '2026-06-07'),

(9, 4, 'deposit', 1000, '2026-06-01'),
(10, 4, 'deposit', 1500, '2026-06-02'),
(11, 4, 'withdrawal', 2200, '2026-06-03'),

(12, 5, 'deposit', 300, '2026-06-05'),
(13, 5, 'deposit', 400, '2026-06-06'),
(14, 5, 'withdrawal', 100, '2026-06-10'),

(15, 6, 'deposit', 200, '2026-06-08'),
(16, 6, 'withdrawal', 150, '2026-06-12'),

(17, 7, 'deposit', 2000, '2026-06-10'),
(18, 7, 'deposit', 2500, '2026-06-11'),
(19, 7, 'withdrawal', 4300, '2026-06-12'),

(20, 8, 'deposit', 100, '2026-06-15'),
(21, 8, 'deposit', 150, '2026-06-16'),
(22, 8, 'withdrawal', 50, '2026-06-18');

-- Bets data
INSERT INTO bets (bet_id, player_id, game, bet_amount, win_amount, bet_date)
VALUES
(1, 1, 'Roulette', 20, 40, '2026-06-01'),
(2, 1, 'Blackjack', 30, 0, '2026-06-02'),
(3, 1, 'Roulette', 50, 100, '2026-06-05'),

(4, 2, 'Blackjack', 100, 200, '2026-06-02'),
(5, 2, 'Roulette', 150, 0, '2026-06-02'),
(6, 2, 'Blackjack', 200, 400, '2026-06-03'),
(7, 2, 'Roulette', 100, 0, '2026-06-05'),

(8, 3, 'Slots', 20, 0, '2026-06-04'),
(9, 3, 'Slots', 30, 50, '2026-06-07'),

(10, 4, 'Roulette', 500, 1000, '2026-06-01'),
(11, 4, 'Blackjack', 700, 0, '2026-06-02'),
(12, 4, 'Roulette', 600, 1200, '2026-06-03'),

(13, 5, 'Slots', 100, 200, '2026-06-05'),
(14, 5, 'Roulette', 150, 0, '2026-06-06'),
(15, 5, 'Slots', 200, 300, '2026-06-08'),

(16, 6, 'Blackjack', 50, 0, '2026-06-08'),
(17, 6, 'Roulette', 100, 150, '2026-06-12'),

(18, 7, 'Roulette', 1000, 2000, '2026-06-10'),
(19, 7, 'Blackjack', 1200, 0, '2026-06-10'),
(20, 7, 'Roulette', 1500, 3000, '2026-06-11'),
(21, 7, 'Blackjack', 1000, 0, '2026-06-11'),
(22, 7, 'Roulette', 800, 1600, '2026-06-12'),

(23, 8, 'Slots', 50, 0, '2026-06-15'),
(24, 8, 'Slots', 70, 100, '2026-06-16');

-- 3. PLAYER ANALYSIS

-- Find players from the UK
SELECT *
FROM players
WHERE country = 'UK';

-- Sort players by registration date
SELECT *
FROM players
ORDER BY registration_date DESC;

-- 4. TRANSACTION ANALYSIS

-- Calculate total deposits for each player
SELECT 
    player_id,
    SUM(amount) AS total_deposits
FROM transactions
WHERE type = 'deposit'
GROUP BY player_id;

-- Find players with total deposits above 1000
SELECT 
    player_id,
    SUM(amount) AS total_deposits
FROM transactions
WHERE type = 'deposit'
GROUP BY player_id
HAVING SUM(amount) > 1000;

-- 5. BETTING ANALYSIS

-- Count total bets for each player
SELECT 
    player_id,
    COUNT(*) AS total_bets
FROM bets
GROUP BY player_id
ORDER BY total_bets DESC;

-- Find players with high betting activity
SELECT 
    player_id,
    COUNT(*) AS total_bets,
    SUM(bet_amount) AS total_bet_amount
FROM bets
GROUP BY player_id
HAVING COUNT(*) >= 4
ORDER BY total_bet_amount DESC;

-- 6. JOIN ANALYSIS

-- Combine player information with transaction data
SELECT 
    p.name,
    p.country,
    SUM(CASE 
        WHEN t.type = 'deposit' THEN t.amount
        ELSE 0
    END) AS total_deposits,
    SUM(CASE 
        WHEN t.type = 'withdrawal' THEN t.amount
        ELSE 0
    END) AS total_withdrawals
FROM players p
JOIN transactions t
    ON p.player_id = t.player_id
GROUP BY p.player_id, p.name, p.country;

-- Combine player information with betting activity
SELECT 
    p.name,
    p.country,
    COUNT(b.bet_id) AS total_bets,
    SUM(b.bet_amount) AS total_bet_amount
FROM players p
JOIN bets b
    ON p.player_id = b.player_id
GROUP BY p.player_id, p.name, p.country
ORDER BY total_bet_amount DESC;

-- 7. FINAL RISK ANALYSIS

-- Create player risk overview
SELECT 
    p.name,
    p.country,
    COALESCE(t.total_deposits, 0) AS total_deposits,
    COALESCE(t.total_withdrawals, 0) AS total_withdrawals,
    COALESCE(b.total_bets, 0) AS total_bets,
    COALESCE(b.total_bet_amount, 0) AS total_bet_amount
FROM players p

LEFT JOIN (
    SELECT 
        player_id,
        SUM(CASE 
            WHEN type = 'deposit' THEN amount
            ELSE 0
        END) AS total_deposits,
        SUM(CASE 
            WHEN type = 'withdrawal' THEN amount
            ELSE 0
        END) AS total_withdrawals
    FROM transactions
    GROUP BY player_id
) t
    ON p.player_id = t.player_id

LEFT JOIN (
    SELECT 
        player_id,
        COUNT(*) AS total_bets,
        SUM(bet_amount) AS total_bet_amount
    FROM bets
    GROUP BY player_id
) b
    ON p.player_id = b.player_id

ORDER BY total_deposits DESC;

-- Assign a simplified risk flag based on player activity
SELECT 
    *,
    CASE
        WHEN total_deposits >= 2000 
             AND total_bets >= 4
        THEN 'High Activity'

        WHEN total_deposits >= 1000
        THEN 'Review'

        ELSE 'Normal'
    END AS risk_flag
FROM (
    SELECT 
        p.name,
        p.country,
        COALESCE(t.total_deposits, 0) AS total_deposits,
        COALESCE(t.total_withdrawals, 0) AS total_withdrawals,
        COALESCE(b.total_bets, 0) AS total_bets,
        COALESCE(b.total_bet_amount, 0) AS total_bet_amount

    FROM players p

    LEFT JOIN (
        SELECT 
            player_id,
            SUM(CASE 
                WHEN type = 'deposit' THEN amount
                ELSE 0
            END) AS total_deposits,

            SUM(CASE 
                WHEN type = 'withdrawal' THEN amount
                ELSE 0
            END) AS total_withdrawals

        FROM transactions
        GROUP BY player_id
    ) t
        ON p.player_id = t.player_id

    LEFT JOIN (
        SELECT 
            player_id,
            COUNT(*) AS total_bets,
            SUM(bet_amount) AS total_bet_amount

        FROM bets
        GROUP BY player_id
    ) b
        ON p.player_id = b.player_id
);











