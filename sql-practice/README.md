# SQL Practice

My SQL practice queries, organized by topic, as I work toward a career in **Site Reliability Engineering (SRE)**.

I spent three years in production support for trading applications, where I searched logs and data to find out why things broke. This repo is where I build the SQL side of that skill set.

**Certification:** HackerRank SQL (Basic), November 2026

## What's inside

| Folder | Topic |
|---|---|
| [`schema/`](schema/setup.sql) | A small, made-up trading database (traders + trades) to run every query against |
| [`01-filtering/`](01-filtering/filtering.sql) | WHERE, AND/OR, IN, LIKE, IS NULL, comparisons |
| [`02-sorting/`](02-sorting/sorting.sql) | ORDER BY, DISTINCT, LIMIT |
| [`03-group-by-having/`](03-group-by-having/group_by_having.sql) | COUNT, SUM, AVG, GROUP BY, HAVING |
| [`04-joins/`](04-joins/joins.sql) | JOIN on a shared key, JOIN + GROUP BY |
| [`notes/`](notes/lessons-learned.md) | Mistakes I made while learning and the rules I follow now |

Each query starts with a comment saying the question it answers.

## How to run it

1. Open any online SQL editor that supports SQLite (for example, sqliteonline.com), or install SQLite.
2. Run `schema/setup.sql` to create the tables and sample data.
3. Run any query file.

All data is fictional.

## What's next

- [ ] SQL Intermediate: LEFT JOIN, CASE WHEN, subqueries, 3-table joins
- [ ] HackerRank SQL (Intermediate)
- [ ] Bash + SQL project: a script that parses log files and loads them into a database for analysis
