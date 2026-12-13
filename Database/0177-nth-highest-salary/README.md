# 177. Nth Highest Salary

![Medium](https://img.shields.io/badge/Difficulty-Medium-ffc01e?style=flat-square) [Open on LeetCode](https://leetcode.com/problems/nth-highest-salary/)

`Database`

## Intuition  
The only thing that matters for the *n*‑th highest salary is the ordering of **distinct** salary values. If we sort those values in descending order, the element at position *n*‑1 (zero‑based) is exactly the answer. A naïve solution might first collect all rows, deduplicate with a hash set, sort them, and then walk the list—incurring extra passes and auxiliary storage. The insight that a single `ORDER BY … DESC` together with `LIMIT 1 OFFSET n‑1` can produce the same result eliminates all that work. This is the classic “order‑by‑with‑limit/offset” pattern for rank‑based queries.

## Approach  
1. **Convert to zero‑based offset** – `set n = n - 1;` turns the 1‑based rank into the offset required by MySQL’s `OFFSET` clause.  
2. **Select distinct salaries** – `select distinct salary from employee` removes duplicates so that equal salaries do not occupy multiple ranks.  
3. **Order descending** – `order by salary desc` creates the ranking where the highest salary appears first.  
4. **Pick the target row** – `limit 1 offset n` returns exactly one row: the one that lies *n* positions after the start of the ordered list.  
5. **Return the scalar** – The function returns the selected salary; if the `SELECT` yields no row (i.e., fewer than *N* distinct salaries), MySQL returns `NULL`, satisfying the problem requirement.

**Edge‑case handling**  
- When `N = 1`, after step 1 the offset becomes `0`, so the highest salary is returned.  
- If the table contains fewer than `N` distinct salaries, step 4 produces an empty result set, and the function automatically returns `NULL`.  
- The code assumes `N` is positive; a non‑positive `N` would produce a negative offset, which MySQL treats as `0`, effectively returning the highest salary—this matches the usual contract that ranks start at 1.

## Dry Run  

Input table  

| id | salary |
|----|--------|
| 1  | 100    |
| 2  | 200    |
| 3  | 200    |
| 4  | 300    |

`N = 2`

| Step | Action | Intermediate state | Note |
|------|--------|--------------------|------|
| 1 | `set n = n-1` | `n = 1` | Convert to zero‑based offset |
| 2 | `select distinct salary` | `{100,200,300}` | Duplicates removed |
| 3 | `order by salary desc` | `{300,200,100}` | Highest first |
| 4 | `limit 1 offset n` | picks element at index 1 → `200` | Desired 2nd highest |
| 5 | `return` | `200` | Function yields the answer |

The final state is a single scalar `200`, which is the 2‑nd highest distinct salary.

## Complexity  
- **Time:** `O(m log m)` – the `ORDER BY` sorts the `m` distinct salary values, where `m ≤ number of rows`.  
- **Space:** `O(m)` – MySQL must hold the distinct salaries for sorting; the output itself is a single integer and does not affect the asymptotic bound.

## Solution (MySQL)

```sql
CREATE FUNCTION getNthHighestSalary(N INT) RETURNS INT
BEGIN
set n= n-1;
  RETURN (
      # Write your MySQL query statement below.
        select distinct salary from employee
        order by salary desc
        limit 1 offset n
  );
END
```

---

**Runtime** 506 ms (beats 56.4%) · **Memory** 0B (beats 100.0%)

<sub>Synced by AILeetHub on 2026-12-13.</sub>
