# 176. Second Highest Salary

![Medium](https://img.shields.io/badge/Difficulty-Medium-ffc01e?style=flat-square) [Open on LeetCode](https://leetcode.com/problems/second-highest-salary/)

`Database`

## Intuition  
The second highest distinct salary is simply the greatest salary that is **strictly smaller** than the overall maximum salary. Computing the global maximum once and then discarding it lets us avoid a second full scan, a self‑join, or any auxiliary data structure. The naive way would be to sort all salaries or to keep a running list of top two values, both of which cost extra time or memory. Recognizing the “max‑under‑max” property reduces the problem to two constant‑time aggregations. This is a classic use of the **two‑step aggregation** pattern.

## Approach  
1. **Find the global maximum** – the subquery `select max(salary) from Employee` returns the highest salary `M`.  
2. **Restrict the outer query** – `where salary < (subquery)` filters out rows whose salary equals `M`, leaving only salaries strictly less than the maximum.  
3. **Aggregate the filtered set** – `select max(salary) as secondhighestsalary` computes the largest remaining salary, which is exactly the second highest distinct value.  
4. **Handle the empty‑set case** – if the filtered set is empty (i.e., the table has fewer than two distinct salaries), `max` on an empty set yields `NULL`, satisfying the required output.  

Key edge‑case decisions:  
- The `where` clause uses `<` (not `<=`) to exclude the top salary; using `<=` would incorrectly return the same maximum when duplicates exist.  
- No explicit `GROUP BY` is needed because we are interested in a single scalar result.  
- The query works for any number of rows, including zero rows, because both `max` aggregations gracefully return `NULL` when no input rows satisfy the condition.

## Dry Run  

**Input table**

| id | salary |
|----|--------|
| 1  | 100    |
| 2  | 200    |
| 3  | 300    |
| 4  | 300    |

| Step | Subquery `max(salary)` (M) | Outer `where salary < M` rows | Outer `max(salary)` result | Note |
|------|----------------------------|------------------------------|----------------------------|------|
| 1    | 300                        | 100, 200                     | 200                        | Global max found; rows equal to 300 excluded |
| 2    | –                          | –                            | 200                        | Final result returned as `secondhighestsalary` |

The filtered set contains the distinct salaries `{100, 200}`; the outer `max` picks `200`, which is the second highest distinct salary.

## Complexity  
- **Time:** O(n) – the subquery scans the table once to compute the global maximum, and the outer query scans it a second time (still linear) to compute the max under that threshold.  
- **Space:** O(1) – only a few scalar variables (`M` and the final result) are stored; no additional data structures grow with the input size.

## Solution (MySQL)

```sql
# Write your MySQL query statement below
select max(salary) as secondhighestsalary from Employee 
where salary < (select max(salary) from Employee);
```

---

**Runtime** 256 ms (beats 74.7%) · **Memory** 0B (beats 100.0%)

<sub>Synced by AILeetHub on 2026-12-13.</sub>
