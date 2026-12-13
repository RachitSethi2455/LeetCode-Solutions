# 595. Big Countries

![Easy](https://img.shields.io/badge/Difficulty-Easy-00b8a3?style=flat-square) [Open on LeetCode](https://leetcode.com/problems/big-countries/)

`Database`

## Intuition  
A country is “big” precisely when **either** its `area` reaches three million or its `population` reaches twenty‑five million. Because the predicate is a simple disjunction, we can decide the status of each row independently without any extra passes, auxiliary structures, or joins. The naïve approach would be to scan the table, collect qualifying rows in a temporary list, then output them—costing an additional O(n) pass and extra memory. Recognizing that the condition can be expressed directly in a `WHERE` clause eliminates both the extra traversal and the auxiliary storage. This is the classic *filter‑by‑predicate* pattern in relational algebra.

## Approach  
1. **Project the required columns** – `SELECT name, population, area` chooses exactly the fields the problem asks for, discarding `continent` and `gdp`.  
2. **Apply the big‑country predicate** – `WHERE area >= 3000000 OR population >= 25000000` keeps a row iff at least one of the two thresholds holds.  
   - *Exit condition*: The relational engine evaluates the predicate for every row; there is no explicit loop to exit, but the engine stops after the last row.  
   - *Invariant*: After processing any prefix of the table, all rows emitted so far satisfy the predicate, and no row that fails the predicate has been emitted.  
3. **Return the result set** – The engine materializes the filtered projection in any order, satisfying the “any order” requirement.  

Edge‑case handling is implicit: an empty `World` table yields an empty result; a single‑row table is processed exactly the same way; duplicate `name` values cannot appear because `name` is a primary key, so the projection never collapses rows. The comparison uses `>=` rather than `>` because the thresholds are inclusive by definition.

## Dry Run  
Input `World` (four rows):

| name      | area   | population |
|-----------|--------|------------|
| A         | 2 900 000 | 20 000 000 |
| B         | 3 100 000 | 10 000 000 |
| C         | 1 500 000 | 30 000 000 |
| D         | 500 000   | 5 000 000  |

| Iteration | name | area   | population | predicate (`area >= 3000000 OR population >= 25000000`) | Action                |
|-----------|------|--------|------------|----------------------------------------------------------|-----------------------|
| 1         | A    | 2 900 000 | 20 000 000 | false                                                    | excluded              |
| 2         | B    | 3 100 000 | 10 000 000 | true (area)                                              | emitted (`B`)         |
| 3         | C    | 1 500 000 | 30 000 000 | true (population)                                        | emitted (`C`)         |
| 4         | D    | 500 000   | 5 000 000  | false                                                    | excluded              |

Final output contains rows **B** and **C**, exactly those whose area or population meets the required thresholds.

## Complexity  
- **Time:** O(n) – the engine evaluates the `WHERE` clause once per row, scanning the `World` table of size *n*.  
- **Space:** O(1) extra – only a constant amount of bookkeeping is needed; the output rows themselves are not counted against the auxiliary space budget.

## Solution (MySQL)

```sql
# Write your MySQL query statement below
select name,population,area from World 
where area >= 3000000 or population >= 25000000;
```

---

**Runtime** 250 ms (beats 96.9%) · **Memory** 0B (beats 100.0%)

<sub>Synced by AILeetHub on 2026-12-13.</sub>
