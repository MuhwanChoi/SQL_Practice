/*
================================================================================
Platform: LeetCode
Problem: 1978. Employees Whose Manager Left the Company
Difficulty: Easy
Category: Subquery (NOT IN / NOT EXISTS) / Self-Anti-Join (LEFT JOIN + IS NULL)
Link: https://leetcode.com/problems/employees-whose-manager-left-the-company/
================================================================================

[Problem Summary]
- Find the IDs of the employees whose salary is strictly less than `$30000` and
  whose manager left the company.
- When a manager leaves the company, their information is deleted from the
  `Employees` table, but the reports still have their `manager_id` set to the
  manager that left.
- Return the result table ordered by `employee_id`.

[Key Concept & Retrospective: NOT IN vs. NULL-Safe Anti-Joins]
1. Separating "Had No Manager" vs. "Manager Left":
   - An employee with `manager_id IS NULL` never had a manager to begin with.
   - Explicitly filtering `manager_id IS NOT NULL` is mandatory before checking
     whether that `manager_id` is missing from `Employees`.

2. Why `NOT IN` Works Here—And Its Real-World Trap (Three-Valued Logic):
   - In `Employees`, `employee_id` is the Primary Key (`NOT NULL`), so
     `manager_id NOT IN (SELECT employee_id FROM Employees)` works reliably.
   - **Production Warning:** If the subquery column ever contains even a single
     `NULL`, `x NOT IN (..., NULL)` evaluates to `UNKNOWN` for every row,
     silently returning **0 rows**.

3. Production-Grade NULL-Safe Alternatives:
   - **Self-Anti-Join (`LEFT JOIN` + `m.employee_id IS NULL`)** or **`NOT EXISTS`**
     are completely immune to `NULL` values in the lookup set and allow query
     optimizers to choose efficient Hash/Index Anti-Joins.
================================================================================
*/

-- [Solution 1] Clean Subquery with NOT IN (Safe Here Because employee_id is PK)
SELECT 
    employee_id
FROM Employees
WHERE salary < 30000
  AND manager_id IS NOT NULL
  AND manager_id NOT IN (
      SELECT employee_id 
      FROM Employees
  )
ORDER BY employee_id ASC;


-- [Solution 2] Production Best Practice: Self-Anti-Join (LEFT JOIN + IS NULL)
SELECT 
    e.employee_id
FROM Employees AS e
LEFT JOIN Employees AS m
    ON e.manager_id = m.employee_id
WHERE e.salary < 30000
  AND e.manager_id IS NOT NULL
  AND m.employee_id IS NULL
ORDER BY e.employee_id ASC;


-- [Solution 3] Alternative: Correlated NOT EXISTS (NULL-Safe)
SELECT 
    e.employee_id
FROM Employees AS e
WHERE e.salary < 30000
  AND e.manager_id IS NOT NULL
  AND NOT EXISTS (
      SELECT 1
      FROM Employees AS m
      WHERE m.employee_id = e.manager_id
  )
ORDER BY e.employee_id ASC;
