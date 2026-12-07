/*
================================================================================
Platform: LeetCode
Problem: 1789. Primary Department for Each Employee
Difficulty: Easy
Category: UNION / GROUP BY & HAVING / Window Functions (COUNT OVER)
Link: https://leetcode.com/problems/primary-department-for-each-employee/
================================================================================

[Problem Summary]
- Employees can belong to multiple departments. When they join other departments,
  they need to decide which department is their primary department (`primary_flag = 'Y'`).
- When an employee belongs to only one department, their primary column is `'N'`.
- Report all employees with their primary department. Return in any order.

[Key Concept & Retrospective: Separating Row-Level vs. Group-Level Conditions]
1. Why a Single GROUP BY Fails & Why UNION Works:
   - The problem combines a row-level condition (`primary_flag = 'Y'`) and a
     group-level condition (`COUNT(*) = 1` per employee).
   - Splitting into two separate queries and combining with `UNION` cleanly handles
     both cases without collapsing rows prematurely.
================================================================================
*/

-- [Solution 1] UNION Approach
SELECT 
    employee_id, 
    department_id
FROM Employee
WHERE primary_flag = 'Y'

UNION

SELECT 
    employee_id, 
    MAX(department_id) AS department_id
FROM Employee
GROUP BY employee_id
HAVING COUNT(*) = 1;


-- [Solution 2] Alternative: Single-Scan Window Function (COUNT OVER)
WITH DeptCounts AS (
    SELECT 
        employee_id,
        department_id,
        primary_flag,
        COUNT(*) OVER (PARTITION BY employee_id) AS dept_cnt
    FROM Employee
)
SELECT 
    employee_id, 
    department_id
FROM DeptCounts
WHERE primary_flag = 'Y' OR dept_cnt = 1;
