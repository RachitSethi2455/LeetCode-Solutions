# 182. Duplicate Emails

![Easy](https://img.shields.io/badge/Difficulty-Easy-00b8a3?style=flat-square) [Open on LeetCode](https://leetcode.com/problems/duplicate-emails/)

`Database`

## Intuition  
The core observation is that duplicate detection reduces to counting how many times each email appears. If an email occurs more than once, it is a duplicate; otherwise it is unique. A naïve approach would scan the table for each row and compare it against every other row, yielding O(n²) time or requiring an auxiliary hash map to store frequencies. By leveraging SQL’s `GROUP BY` clause we can aggregate rows by email in a single pass, and the `HAVING` filter lets us keep only those groups whose count exceeds one. This pattern is the classic “group‑by‑and‑filter” technique for frequency‑based problems.

## Approach  
1. **Select the column to aggregate** – `SELECT email` tells the engine we are interested in the email values themselves.  
2. **Group rows by email** – `GROUP BY email` creates a bucket for each distinct email address. After this step the engine maintains a running count for each bucket.  
3. **Filter groups with more than one occurrence** – `HAVING COUNT(email) > 1` discards groups whose count is 0 or 1, leaving only duplicates.  
4. **Return the remaining email values** – the query’s result set consists solely of the `email` column from the surviving groups.  

*Exit condition & invariants*: The grouping operation processes the entire `Person` table exactly once; the invariant is that after processing any prefix of rows, the stored count for each seen email equals the number of occurrences in that prefix. The `HAVING` clause is evaluated after the full scan, guaranteeing that only emails with a final count > 1 survive. Edge cases such as an empty table or a table with a single row are handled automatically: the `GROUP BY` produces zero or one group, and the `HAVING` clause removes it because the count never exceeds one.

## Dry Run  
**Input** (Person table)

| id | email      |
|----|------------|
| 1  | a@b.com    |
| 2  | c@d.com    |
| 3  | a@b.com    |
| 4  | d@e.com    |
| 5  | c@d.com    |

| Iteration | Processed rows (ids) | Email counts (partial)                | Action taken                               |
|-----------|----------------------|---------------------------------------|--------------------------------------------|
| 1         | 1                    | a@b.com → 1                           | Group created for a@b.com                  |
| 2         | 1‑2                  | a@b.com → 1, c@d.com → 1              | New group for c@d.com                      |
| 3         | 1‑3                  | a@b.com → 2, c@d.com → 1              | Increment count of a@b.com                 |
| 4         | 1‑4                  | a@b.com → 2, c@d.com → 1, d@e.com → 1 | New group for d@e.com                      |
| 5         | 1‑5                  | a@b.com → 2, c@d.com → 2, d@e.com → 1 | Increment count of c@d.com                 |

After all rows are processed, the `HAVING COUNT(email) > 1` filter keeps `a@b.com` and `c@d.com`. The final result set is `{a@b.com, c@d.com}` because both have a count of 2.

## Complexity  
- **Time:** O(n) – the `GROUP BY` scans the `Person` table once, incrementing a counter for each row; `n` is the number of rows.  
- **Space:** O(k) – the engine stores a count for each distinct email (`k` unique emails). This auxiliary space does not include the output list itself.

## Solution (MySQL)

```sql
# Write your MySQL query statement below
select email from Person
group by email having count(email)>1;
```

---

**Runtime** 331 ms (beats 82.8%) · **Memory** 0B (beats 100.0%)

<sub>Synced by AILeetHub on 2026-12-13.</sub>
