/*
================================================================================
Platform: LeetCode
Problem: 596. Classes More Than 5 Students
Difficulty: Easy
Category: GROUP BY & HAVING Filtering / SQL Execution Order
Link: https://leetcode.com/problems/classes-with-at-least-5-students/
================================================================================

[Problem Summary]
- Find all the classes that have at least five students.
- Return the result table in any order.

[Key Concept & Retrospective: WHERE vs. HAVING & SQL Execution Order]
1. SQL Logical Execution Order (Why HAVING Exists):
   - `FROM` -> `WHERE` -> `GROUP BY` -> `HAVING` -> `SELECT` -> `ORDER BY`
   - `WHERE` filters individual rows **before** aggregation, so aggregate functions
     like `COUNT()` cannot be used inside `WHERE`.
   - `HAVING` filters grouped results **after** `GROUP BY` aggregates the rows.

2. Evolution of the Solution (CTE + WHERE -> Direct GROUP BY + HAVING):
   - Initial Approach (CTE):
     Pre-aggregating `COUNT(student) AS cnt` in a CTE and filtering in an outer
     `WHERE cnt >= 5` works conceptually—in fact, it manually replicates what
     `HAVING` does internally in a single query block.
     (Note: Inside the outer `WHERE`, reference the materialized alias `cnt` directly,
     not `COUNT(student) AS cnt`.)
   - Optimal Approach:
     Combine `GROUP BY class` with `HAVING COUNT(student) >= 5` to eliminate
     the intermediate CTE materialization.
================================================================================
*/

-- [Solution 1] Direct GROUP BY + HAVING
SELECT 
    class
FROM Courses
GROUP BY class
HAVING COUNT(student) >= 5;


-- [Solution 2] Alternative: CTE Pre-Aggregation + Outer WHERE Filter
WITH ClassCounts AS (
    SELECT 
        class,
        COUNT(student) AS student_cnt
    FROM Courses
    GROUP BY class
)
SELECT 
    class
FROM ClassCounts
WHERE student_cnt >= 5;
