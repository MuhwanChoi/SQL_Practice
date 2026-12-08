/*
================================================================================
Platform: LeetCode
Problem: 610. Triangle Judgement
Difficulty: Easy
Category: CASE WHEN Conditional Logic / Triangle Inequality Theorem
Link: https://leetcode.com/problems/triangle-judgement/
================================================================================

[Problem Summary]
- Report for every three line segments whether they can form a triangle.
- Return the result table in any order.

[Key Concept & Retrospective: Triangle Inequality & CASE WHEN Syntax]
1. Triangle Inequality Theorem:
   - Three segments (x, y, z) form a valid triangle if and only if the sum of
     any two sides is strictly greater than the third side:
     `x + y > z AND x + z > y AND y + z > x`.
   - Equivalently, using the complement (failure conditions): if any two sides
     sum to `<=` the third side, return `'No'`; otherwise `'Yes'`.

2. Built-in Protection Against Zero & Negative Edge Cases:
   - Even if `x`, `y`, or `z` contains `0` or negative integers (e.g., `0, 5, 5`
     or `-1, 2, 2`), at least one of the three inequality checks fails automatically,
     so no separate `x > 0 AND y > 0 AND z > 0` check is required.
================================================================================
*/

-- [Solution 1] First Trial right after seeing the question
SELECT 
    x,
    y,
    z,
    CASE
        WHEN x + y <= z THEN 'No'
        WHEN x + z <= y THEN 'No'
        WHEN y + z <= x THEN 'No'
        ELSE 'Yes'
    END AS triangle
FROM Triangle;


-- [Solution 2] Compact Single-Condition CASE WHEN
SELECT 
    x,
    y,
    z,
    CASE 
        WHEN x + y > z AND x + z > y AND y + z > x THEN 'Yes'
        ELSE 'No'
    END AS triangle
FROM Triangle;


-- [Solution 3] IF()
SELECT 
    x,
    y,
    z,
    IF(x + y > z AND x + z > y AND y + z > x, 'Yes', 'No') AS triangle
FROM Triangle;
