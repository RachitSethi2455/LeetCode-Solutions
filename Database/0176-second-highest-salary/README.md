# 176. Second Highest Salary

![Medium](https://img.shields.io/badge/Difficulty-Medium-ffc01e?style=flat-square) [Open on LeetCode](https://leetcode.com/problems/second-highest-salary/)

`Database`

## Intuition  
The key observation is that the *second highest distinct* salary is exactly the salary whose dense‑rank (when salaries are ordered descending) equals 2. By using `dense_rank()` we automatically collapse duplicate salaries into the same rank, so we never need a separate deduplication step. A naïve approach would sort the salaries, remove duplicates, and then pick the element at index 1, which requires an extra pass or a temporary hash set. The dense‑rank window function captures both sorting and deduplication in a single scan, fitting the classic **window‑function** pattern.

## Approach  
1. **Rank salaries** –  
   ```sql
   select salary,
          dense_rank() over (order by salary desc) as rnk
   from employee
   ```  
   *Loop invariant*: after processing the first *k* rows in descending order, `rnk` equals the count of distinct salary values seen so far. The loop terminates when every row has been examined.  
2. **Filter to rank 2** –  
   The outer query keeps only rows where `rnk = 2`. Because `dense_rank` does not increase for equal salaries, all rows with the second‑largest distinct salary survive, regardless of how many employees earn it.  
3. **Select the salary** –  
   ```sql
   select max(salary) as secondhighestsalary
   from ( … ) x
   where rnk = 2;
   ```  
   `max` collapses the possibly multiple rows from step 2 into a single value. If no row has `rnk = 2` (i.e., the table contains fewer than two distinct salaries), the `where` clause yields an empty set and `max` returns `NULL`, satisfying the required “null when no second highest” behavior.  

**Edge‑case handling**:  
- Empty table → inner query produces no rows, outer `max` returns `NULL`.  
- Single distinct salary → no row with `rnk = 2`, again `NULL`.  
- Duplicate highest salary → both copies receive `rnk = 1`; the next lower distinct salary gets `rnk = 2`, which is exactly what we need.

## Dry Run  

**Input**  

| id | salary |
|----|--------|
| 1  | 100    |
| 2  | 200    |
| 3  | 300    |
| 4  | 200    |

**Ranking phase (ordered by salary desc)**  

| step | salary | rnk | note |
|------|--------|-----|------|
| 1    | 300    | 1   | first distinct value |
| 2    | 200    | 2   | new distinct value, rank increments |
| 3    | 200    | 2   | same as previous salary, rank unchanged |
| 4    | 100    | 3   | next distinct value |

**Filtering & aggregation**  

Rows with `rnk = 2` are the two 200 entries; `max(salary)` over them yields **200**. Hence the final result column `SecondHighestSalary` contains 200.

## Complexity  
- **Time:** O(n) – the window function scans each of the *n* rows once, assigning a rank in linear time; the outer `max` scans at most the rows with rank 2.  
- **Space:** O(n) – the derived table holds a rank for every input row; no additional structures beyond this intermediate result are allocated. (Output size is O(1).)

## Solution (MySQL)

```sql
# Write your MySQL query statement below
#select max(salary) as secondhighestsalary from Employee 
#where salary < (select max(salary) from Employee);
##select (
##    select salary from Employee
##    order by salary desc
##    limit 1 OFFSET 1) as secondhighestsalary;
select max(salary) as secondhighestsalary
from(
    select salary,dense_rank() over (order by salary desc) as rnk
    from employee
) x where rnk =2; # x can also be writtten --> as ranked salaries where rnk=2;
```

---

**Runtime** 229 ms (beats 92.6%) · **Memory** 0B (beats 100.0%)

<sub>Synced by AILeetHub on 2026-12-13.</sub>
