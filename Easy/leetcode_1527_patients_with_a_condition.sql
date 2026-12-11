/*
================================================================================
Platform: LeetCode
Problem: 1527. Patients With a Condition
Difficulty: Easy
Category: String Pattern Matching (LIKE Wildcards / REGEXP)
Link: https://leetcode.com/problems/patients-with-a-condition/
================================================================================

[Problem Summary]
- Find the `patient_id`, `patient_name`, and `conditions` of patients who have
  Type I Diabetes.
- Type I Diabetes codes always start with the `DIAB1` prefix inside a space-separated
  list of condition codes. Return the result table in any order.

[Key Concept & Retrospective: Prefix Matching Inside Space-Delimited Strings]
1. Avoiding False-Positive Substring Matches:
   - Using `conditions LIKE '%DIAB1%'` incorrectly matches codes where `DIAB1`
     appears mid-word (e.g., `'SADIAB100'`).
   - A valid code starts with `DIAB1` only in two positions:
     a) At the very start of the string: `conditions LIKE 'DIAB1%'`
     b) Immediately after a space separator: `conditions LIKE '% DIAB1%'`
================================================================================
*/

-- [Solution 1] like and % wildcard
SELECT 
    patient_id,
    patient_name,
    conditions
FROM Patients
WHERE conditions LIKE 'DIAB1%' 
   OR conditions LIKE '% DIAB1%';


-- [Solution 2] Alternative: Regular Expression (MySQL REGEXP)
SELECT 
    patient_id,
    patient_name,
    conditions
FROM Patients
WHERE conditions REGEXP '(^| )DIAB1';


-- [Solution 3] Alternative: Leading-Space Normalization
SELECT 
    patient_id,
    patient_name,
    conditions
FROM Patients
WHERE CONCAT(' ', conditions) LIKE '% DIAB1%';
