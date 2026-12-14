/*
================================================================================
Platform: LeetCode
Problem: 1484. Group Sold Products By The Date
Difficulty: Easy
Category: String Aggregation (GROUP_CONCAT, COUNT DISTINCT, GROUP BY)
Link: https://leetcode.com/problems/group-sold-products-by-the-date/
================================================================================

[Problem Summary]
- Write a solution to find for each date the number of different products sold
  and their names.
- The sold product names for each date should be sorted lexicographically.
- Return the result table ordered by `sell_date`.

[Key Concept & Retrospective: Vertical String Aggregation with GROUP_CONCAT]
1. `CONCAT` vs. `GROUP_CONCAT`:
   - `CONCAT(a, b)` combines columns horizontally within a single row.
   - `GROUP_CONCAT(...)` is an aggregate function that collapses multiple rows
     within each `GROUP BY` partition vertically into a single delimited string.

2. `GROUP_CONCAT`:
   - `DISTINCT product`: Deduplicates repeated product entries within the same date
     before concatenation.
   - `ORDER BY product ASC`: Sorts the deduplicated values lexicographically
     prior to joining them.
   - `SEPARATOR ','`: Specifies the delimiter between items (defaults to `,` in
     MySQL if omitted, though explicitly declaring it improves readability).

================================================================================
*/

-- [Solution] Daily Distinct Product Count & Lexicographical String Aggregation
SELECT 
    sell_date,
    COUNT(DISTINCT product) AS num_sold,
    GROUP_CONCAT(
        DISTINCT product 
        ORDER BY product ASC 
        SEPARATOR ','
    ) AS products
FROM Activities
GROUP BY sell_date
ORDER BY sell_date ASC;
