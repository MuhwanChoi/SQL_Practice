/*
================================================================================
Platform: LeetCode
Problem: 1327. List the Products Ordered in a Period
Difficulty: Easy
Category: Date Range Filtering (SARGable Queries), JOIN & Aggregation (HAVING)
Link: https://leetcode.com/problems/list-the-products-ordered-in-a-period/
================================================================================

[Problem Summary]
- Write a solution to get the names of products that have at least 100 units
  ordered in February 2020 and their amount.
- Return the result table in any order.

[Key Concept & Retrospective: SARGable Date Range Filtering & JOIN Semantics]
1. Half-Open Interval Date Filtering (`>= '2020-02-01' AND < '2020-03-01'`):
   - Internally, SQL `DATE` and `DATETIME` columns are stored as continuous
     chronological values rather than plain strings, allowing direct inequality
     comparisons (`>=`, `<`).
   - Using `>= '2020-02-01' AND < '2020-03-01'` avoids two common pitfalls:
     a) Leap-year edge cases (February 2020 has 29 days) and `DATETIME` time-of-day
        truncation issues (`<= '2020-02-29'` drops timestamps after `00:00:00`).
     b) Non-SARGable expressions like `LIKE '2020-02%'` (implicit string cast) or
        `YEAR(order_date) = 2020 AND MONTH(order_date) = 2`, which disable index usage.

2. `INNER JOIN` vs. `LEFT JOIN` with a `WHERE` Filter:
   - Filtering an outer-joined table in the `WHERE` clause (`WHERE o.order_date ...`)
     eliminates `NULL` rows produced by unmatched products, effectively converting
     a `LEFT JOIN` into an `INNER JOIN`. Using `INNER JOIN` directly states intent.

3. Strict ANSI SQL `GROUP BY` Compliance:
   - Including all non-aggregated `SELECT` columns (`GROUP BY p.product_id, p.product_name`)
     ensures cross-DBMS compatibility across MySQL, PostgreSQL, and Oracle.
================================================================================
*/

-- 
SELECT 
    p.product_name,
    SUM(o.unit) AS unit
FROM Products AS p
INNER JOIN Orders AS o
    ON p.product_id = o.product_id
WHERE o.order_date >= '2020-02-01' 
  AND o.order_date < '2020-03-01'
GROUP BY p.product_id, p.product_name
HAVING SUM(o.unit) >= 100;
