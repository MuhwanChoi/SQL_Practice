/*
================================================================================
Platform: LeetCode
Problem: 196. Delete Duplicate Emails
Difficulty: Easy
Category: DML Operations / Self-JOIN Deduplication
Link: https://leetcode.com/problems/delete-duplicate-emails/
================================================================================

[Problem Summary]
- Write a solution to delete all duplicate emails, keeping only one unique email
  with the smallest `id`.
- Note: Write a `DELETE` statement (not a `SELECT` statement). After running your
  script, the answer shown is the modified `Person` table.

[Key Concept & Retrospective: Self-JOIN Deduplication Mechanics]
1. Logical Execution Flow (Cartesian Product -> Filtering -> Target Deletion):
   - `FROM Person p1 JOIN Person p2` conceptually pairs every row with every
     other row (an N x N temporary working set of aliases `p1` and `p2` pointing
     to the single underlying `Person` table).
   - `ON p1.email = p2.email AND p1.id > p2.id` filters this working set so that:
     a) Only matching emails are paired (`p1.email = p2.email`).
     b) Self-matches (`1 > 1`) and the smallest `id` per email (`1 > 3`) evaluate
        to FALSE, protecting unique rows and the earliest record.
     c) Any subsequent duplicate row (`p1.id = 3` paired with `p2.id = 1`)
        evaluates to TRUE (`3 > 1`) and remains in the working set.
   - `DELETE p1` deletes the physical rows in `Person` referenced by the `p1` alias.
================================================================================
*/

-- [Solution 1] Multi-Table DELETE with Self-JOIN (MySQL Optimal & Standard)
DELETE p1
FROM Person p1
JOIN Person p2
    ON p1.email = p2.email
   AND p1.id > p2.id;
