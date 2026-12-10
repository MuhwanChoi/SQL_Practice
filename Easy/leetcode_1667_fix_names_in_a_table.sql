/*
================================================================================
Platform: LeetCode
Problem: 1667. Fix Names in a Table
Difficulty: Easy
Category: String Manipulation (CONCAT, UPPER, LOWER, LEFT, SUBSTRING)
Link: https://leetcode.com/problems/fix-names-in-a-table/
================================================================================

[Problem Summary]
- Write a solution to fix the names so that only the first character is uppercase
  and the rest are lowercase.
- Return the result table ordered by `user_id`.

[Key Concept & Retrospective: String Slicing & 1-Based Indexing in SQL]
1. SQL String Indexing Starts at 1 (1-Based Indexing):
   - Unlike Python/R (0-indexed), SQL string positions begin at `1`.
   - `LEFT(name, 1)` (or `SUBSTRING(name, 1, 1)`) extracts the first character.
   - `SUBSTRING(name, 2)` omits the optional length parameter, instructing SQL to
     slice from position `2` all the way to the end of the string regardless of length.

2. Edge-Case Safety (Single-Character Names):
   - If `name` has length 1 (e.g., `'a'`), `SUBSTRING('a', 2)` safely returns an
     empty string `''` (not `NULL` or an out-of-bounds error), so `CONCAT('A', '')`
     cleanly evaluates to `'A'`.
================================================================================
*/

-- [Solution 1] Standard String Slicing & Concatenation
SELECT 
    user_id,
    CONCAT(
        UPPER(LEFT(name, 1)),
        LOWER(SUBSTRING(name, 2))
    ) AS name
FROM Users
ORDER BY user_id ASC;


-- [Solution 2] Pure SUBSTRING Variant (Explicit Start & Length)
SELECT 
    user_id,
    CONCAT(
        UPPER(SUBSTRING(name, 1, 1)),
        LOWER(SUBSTRING(name, 2))
    ) AS name
FROM Users
ORDER BY user_id ASC;
