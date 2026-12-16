/*
================================================================================
Platform: LeetCode
Problem: 1517. Find Users With Valid E-Mails
Difficulty: Easy
Category: Regular Expressions (REGEXP_LIKE, Case-Sensitivity, Pattern Anchors)
Link: https://leetcode.com/problems/find-users-with-valid-e-mails/
================================================================================

[Problem Summary]
- Write a solution to find the users who have valid emails.
- A valid e-mail has a prefix name and a domain where:
  1. The prefix name is a string that may contain letters (upper or lower case),
     digits, underscore '_', period '.', and/or dash '-'.
  2. The prefix name must start with a letter.
  3. The domain is '@leetcode.com' (case-sensitive).
- Return the result table in any order.

[Key Concept & Retrospective: Anatomy of Regular Expressions in SQL]
1. Four Core Building Blocks of the Pattern `'^[a-zA-Z][a-zA-Z0-9_.-]*@leetcode\\.com$'`:
   - `^` and `$` (Anchors): Pin the match strictly to the start (`^`) and end (`$`)
     of the string so trailing junk (e.g., `@leetcode.com.evil`) cannot sneak past.
   - `[a-zA-Z]` (Character Class): Matches exactly one English letter at the very
     beginning of the prefix, rejecting prefixes starting with digits or symbols.
   - `[a-zA-Z0-9_.-]*` (Character Class + Quantifier): Allows zero or more (`*`)
     permitted characters after the initial letter. Using `*` instead of `+` ensures
     single-letter prefixes (e.g., `a@leetcode.com`) remain valid. Placing `-` at
     the end of the bracket avoids interpreting it as a character range.
   - `\\.` (Escaped Metacharacter): In regex, an unescaped `.` matches any single
     character. Escaping it as `\\.` inside a SQL string literal passes `\.` to the
     regex engine so only a literal dot is matched.

2. Case-Sensitivity Pitfall (`REGEXP` vs. `REGEXP_LIKE(..., 'c')`):
   - In MySQL, standard `REGEXP` defaults to the column's collation, which is
     typically case-insensitive (`_ci`), erroneously accepting `@leetcode.COM`.
   - Using `REGEXP_LIKE(mail, pattern, 'c')` enforces strict case-sensitive (`'c'`)
     matching so uppercase domain variants are properly rejected.
================================================================================
*/

-- [Solution] Case-Sensitive Regular Expression Validation (MySQL 8.0+)
SELECT 
    user_id,
    name,
    mail
FROM Users
WHERE REGEXP_LIKE(mail, '^[a-zA-Z][a-zA-Z0-9_.-]*@leetcode\\.com$', 'c');
