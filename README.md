# Gaming Risk Analysis

## Project Overview

This project demonstrates basic SQL skills for analyzing player activity in an online gaming environment.
The analysis focuses on player information, deposits, withdrawals and betting activity. SQL queries are used to aggregate data, combine multiple tables and identify players with higher levels of activity that may require further review.
The project uses a small sample dataset created for demonstration purposes.

## Database Structure

The database contains three main tables:

- `players` — player information, including country and registration date.
- `transactions` — deposits and withdrawals made by players.
- `bets` — betting activity, including game, bet amount and win amount.

## SQL Skills Demonstrated
- SELECT and filtering with WHERE
- Sorting with ORDER BY
- Aggregations with SUM, COUNT and AVG
- GROUP BY and HAVING
- CASE expressions
- INNER JOIN and LEFT JOIN
- Subqueries
- COALESCE for handling NULL values
- Conditional aggregation

## Risk Analysis

The project includes a simplified rule-based risk flag based on player activity.
Players are classified using transaction and betting activity:

- `High Activity` — total deposits >= 2000 and total bets >= 4.
- `Review` — total deposits >= 1000.
- `Normal` — all other cases.

## Key Analysis

The final analysis combines player, transaction and betting data into a single overview.
The analysis allows us to compare:

- Total deposits
- Total withdrawals
- Number of bets
- Total betting amount
- Player country
- Simplified risk flag

This type of analysis can help a Risk Analyst identify players with unusually high levels of activity for further investigation

## Project Structure

gaming_risk_analysis/
-gaming_risk_analysis.db
-database.sql
-README.md


