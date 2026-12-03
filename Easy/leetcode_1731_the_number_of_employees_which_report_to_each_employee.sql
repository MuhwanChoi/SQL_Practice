/*
================================================================================
Platform: LeetCode
Problem: 1731. The Number of Employees Which Report to Each Employee
Difficulty: Easy
Category: Self-JOIN / INNER JOIN Filtering / GROUP BY & Rounding
Link: https://leetcode.com/problems/the-number-of-employees-which-report-to-each-employee/
================================================================================

[Problem Summary]
- For this problem, we will consider a manager an employee who has at least 1 other
  employee reporting to them.
- Write a solution to report the ids and the names of all managers, the number of
  employees who report directly to them, and the average age of the reports rounded
  to the nearest integer.
- Return the result table ordered by `employee_id`.

[Key Concept & Retrospective: Self-JOIN Role Separation & Implicit Filtering]
1. Why Self-JOIN Works Here:
   - Both managers and direct reports live inside the single `Employees` table.
   - By aliasing `Employees` twice—`m` (Manager) and `e` (Subordinate Employee)—we
     can link each manager (`m.employee_id`) to their direct reports (`e.reports_to`).

2. Implicit Filtering via INNER JOIN:
   - Problem requires managers with "at least 1 other employee reporting to them".
   - Using `INNER JOIN` (`JOIN`) automatically excludes non-managers (`reports_count = 0`),
     removing the need for a `LEFT JOIN` + `HAVING COUNT(*) >= 1`.

3. Counting & Rounding Details:
   - `COUNT(e.employee_id)` (or `COUNT(*)`) is preferred over `COUNT(e.reports_to)` as a
     general habit of always counting Primary Keys, though both yield identical results
     under `INNER JOIN`.
   - `ROUND(AVG(e.age), 0)` (or `ROUND(AVG(e.age))`) rounds the average age to the
     nearest integer.
   - Include both `m.employee_id` and `m.name` in `GROUP BY` to remain strictly
     compliant with SQL standard `ONLY_FULL_GROUP_BY` mode.
================================================================================
*/

-- [Solution 1]
SELECT 
    m.employee_id,
    m.name,
    COUNT(e.employee_id) AS reports_count,
    ROUND(AVG(e.age), 0) AS average_age
FROM Employees AS m
JOIN Employees AS e
    ON m.employee_id = e.reports_to
GROUP BY m.employee_id, m.name
ORDER BY m.employee_id ASC;


-- [Solution 2] Alternative: Pre-Aggregating Reports in a CTE Before Joining Names
-- Useful pattern in large production tables to aggregate before joining attributes.
WITH ManagerStats AS (
    SELECT 
        reports_to AS manager_id,
        COUNT(employee_id) AS reports_count,
        ROUND(AVG(age), 0) AS average_age
    FROM Employees
    WHERE reports_to IS NOT NULL
    GROUP BY reports_to
)
SELECT 
    m.employee_id,
    m.name,
    ms.reports_count,
    ms.average_age
FROM Employees AS m
JOIN ManagerStats AS ms
    ON m.employee_id = ms.manager_id
ORDER BY m.employee_id ASC;
