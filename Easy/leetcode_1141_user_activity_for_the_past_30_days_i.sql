/*
================================================================================
Platform: LeetCode
Problem: 1141. User Activity for the Past 30 Days I
Difficulty: Easy
Category: Date Filtering (Inclusive Window) / COUNT(DISTINCT) / GROUP BY
Link: https://leetcode.com/problems/user-activity-for-the-past-30-days-i/
================================================================================

[Problem Summary]
- Find the daily active user count for a period of 30 days ending `2019-07-27` inclusively.
- A user was active on someday if they made at least one activity on that day.
- Return the result table in any order.

[Key Concept & Retrospective: Inclusive Date Math & Off-by-One Traps]
1. The Off-by-One Date Boundary Trap:
   - Requirement: "30 days ending 2019-07-27 **inclusively**".
   - Because `2019-07-27` itself counts as Day 1:
     - July contributes 27 days (`2019-07-01` to `2019-07-27`).
     - June contributes the remaining 3 days (`2019-06-30`, `2019-06-29`, `2019-06-28`).
     - Total = 27 + 3 = 30 days (`2019-06-28` through `2019-07-27`).
   - Dates like `2019-06-25` fall outside this 30-day window and are excluded.
================================================================================
*/

-- [Solution 1] Explicit Inclusive Date Range + COUNT(DISTINCT)
SELECT 
    activity_date AS day,
    COUNT(DISTINCT user_id) AS active_users
FROM Activity
WHERE activity_date BETWEEN '2019-06-28' AND '2019-07-27'
GROUP BY day;
