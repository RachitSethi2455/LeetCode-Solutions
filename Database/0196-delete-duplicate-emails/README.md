# 196. Delete Duplicate Emails

![Easy](https://img.shields.io/badge/Difficulty-Easy-00b8a3?style=flat-square) [Open on LeetCode](https://leetcode.com/problems/delete-duplicate-emails/)

`Database`

## Intuition  
If two rows share the same email, the one with the larger `id` is never needed because the problem requires keeping the smallest `id`. Therefore, we can treat every pair of rows with equal `email` as a “dominated” row (the one with larger `id`). By joining the table to itself on `email` we expose exactly those dominated rows, and a single `DELETE … FROM … JOIN … WHERE p1.id > p2.id` removes them in one pass. The naive approach would be to scan the table repeatedly, collect duplicates in a temporary structure, or issue a separate `DELETE` per duplicate, all of which add extra passes or auxiliary storage. The self‑join eliminates the extra pass and any need for a hash map, giving a constant‑time decision per row.

## Approach  
1. **Self‑join the table** – `person p1 JOIN person p2 ON p1.email = p2.email`.  
   *Invariant*: each pair `(p1, p2)` produced by the join shares the same email.  
2. **Filter to the dominated side** – `WHERE p1.id > p2.id`.  
   *Invariant*: for every duplicate email, exactly the rows whose `id` is larger than some other row’s `id` satisfy the predicate.  
3. **Delete the filtered rows** – `DELETE p1 FROM …`.  
   The `DELETE` targets the alias `p1`, so only the dominated rows are removed while the smallest‑`id` row (which never satisfies `p1.id > p2.id`) stays.  
   Edge cases handled automatically:  
   * Empty table – the join produces no rows, so nothing is deleted.  
   * Single‑row table – no partner exists, predicate never true.  
   * Even vs. odd number of duplicates – each duplicate beyond the first has at least one partner with a smaller `id`, guaranteeing its removal.  
   The `>` operator (not `>=`) is crucial; using `>=` would also match the row with the smallest `id` against itself and delete everything.

## Dry Run  

**Input**  

| id | email               |
|----|---------------------|
| 1  | a@example.com       |
| 2  | b@example.com       |
| 3  | a@example.com       |
| 4  | c@example.com       |
| 5  | b@example.com       |

**Iteration table (each join pair that satisfies the WHERE clause)**  

| Step | p1.id | p1.email      | p2.id | p2.email      | Action                |
|------|-------|---------------|-------|---------------|-----------------------|
| 1    | 3     | a@example.com | 1     | a@example.com | delete p1 (id = 3)    |
| 2    | 5     | b@example.com | 2     | b@example.com | delete p1 (id = 5)    |

No other pairs have `p1.id > p2.id`. After the two deletions the remaining rows are ids 1, 2, 4, which are exactly the smallest ids for each distinct email.

## Complexity  
- **Time:** O(n) – the self‑join scans each row once, and the `WHERE` filter evaluates a constant‑time comparison per produced pair; the total number of produced pairs is bounded by the number of duplicate rows, which is ≤ n.  
- **Space:** O(1) extra – the operation works in place; only the join’s internal cursor is needed, and no auxiliary tables or arrays are allocated beyond the database engine’s temporary join buffers.

## Solution (MySQL)

```sql
# Write your MySQL query statement below
delete p1
from person p1
join person p2
on p1.email = p2.email
where p1.id>p2.id;
```

---

**Runtime** 693 ms (beats 86.3%) · **Memory** 0B (beats 100.0%)

<sub>Synced by AILeetHub on 2026-12-13.</sub>
