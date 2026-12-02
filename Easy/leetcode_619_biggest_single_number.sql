/*
================================================================================
Platform: LeetCode
Problem: 619. Biggest Single Number
Difficulty: Easy
Category: GROUP BY & HAVING / Aggregate NULL Behavior (MAX on Empty Set)
Link: https://leetcode.com/problems/biggest-single-number/
================================================================================

[Problem Summary]
- A single number is a number that appeared only once in the `MyNumbers` table.
- Find the largest single number. If there is no single number, report `null`.

[Empty-Set MAX() Behavior]
1. Why `MAX(...)` Naturally Handles the "No Single Number -> NULL" Edge Case:
   - If you simply did `SELECT num FROM single ORDER BY num DESC LIMIT 1`, an empty
     result set (`single` having 0 rows) would return **0 rows** instead of 1 row
     containing `NULL`.
   - Wrapping the outer query in an aggregate function (`SELECT MAX(num) AS num`)
     without a `GROUP BY` guarantees **always returning exactly 1 row**, evaluating
     to `NULL` when the input set is empty.
================================================================================
*/

-- [Solution 1]
WITH SingleNumbers AS (
    SELECT num
    FROM MyNumbers
    GROUP BY num
    HAVING COUNT(*) = 1
)
SELECT MAX(num) AS num
FROM SingleNumbers;


-- [Solution 2] Inline Derived Table (Subquery in FROM)
SELECT MAX(num) AS num
FROM (
    SELECT num
    FROM MyNumbers
    GROUP BY num
    HAVING COUNT(*) = 1
) AS single_numbers;
