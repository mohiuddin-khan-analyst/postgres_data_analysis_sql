# PostgreSQL Data Analysis — Chinook Music Store

## Dataset Overview
This project is based on the **Chinook Database**, a sample dataset containing interconnected tables such as `customer`, `invoice`, `invoice_line`, `track`, `album`, `artist`, `genre`, and `employee` (plus `media_type` and `playlist` in the full PostgreSQL schema).

## Business Questions Answered

### Set 1 — Easy
1. **Senior-most employee based on job title:** Identifies the most senior employee in the organization based on job title/hierarchy.
2. **Countries with the most invoices:** Counts total invoices per billing country and orders them from highest to lowest.
3. **Top 3 values of total invoice:** Returns the top 3 highest invoice totals.
4. **City with the best customers:** Finds the city with the highest sum of invoice totals (for a promotional music festival) and returns both the city name and total revenue.
5. **Best customer:** Identifies the customer who has spent the most money overall.

### Set 2 — Moderate
6. **Rock music listeners:** Returns `email`, `first_name`, `last_name`, and `genre` for all Rock music listeners, ordered alphabetically by email starting with `A`.
7. **Top 10 rock bands:** Returns the artist name and total track count for the top 10 rock bands in the dataset.
8. **Tracks longer than average song length:** Returns `name` and `milliseconds` for tracks longer than the average song length, ordered longest first.

## SQL Concepts Used
- `JOIN`s across multiple tables
- Common Table Expressions (`WITH` / CTEs) and subqueries
- Aggregations (`COUNT`, `SUM`, `AVG`), `GROUP BY`, `HAVING`, and `ORDER BY`
- Filtering, `LIMIT`, and alphabetical sorting

## Purpose of the Project
This project answers key business questions around customer purchasing habits, genre popularity, track durations, and internal hierarchy through structured SQL queries.

## Project Structure
```text
SQL_Music_Store_Analysis/
├── queries.sql          # All SQL queries written for the analysis
├── README.md            # Project documentation
└── Questions.pdf        # Reference question set
