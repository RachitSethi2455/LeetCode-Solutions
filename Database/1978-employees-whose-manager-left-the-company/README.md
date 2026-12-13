# 1978. Employees Whose Manager Left the Company

![Easy](https://img.shields.io/badge/Difficulty-Easy-00b8a3?style=flat-square) [Open on LeetCode](https://leetcode.com/problems/employees-whose-manager-left-the-company/)

`Database`

## Intuition  
The key observation is that an employee whose manager has left the company is exactly the one whose `manager_id` does **not** appear among the existing `employee_id`s. Combining this with the salary filter (`salary < 30000`) isolates the desired rows in a single pass over the table. A naïve solution would first collect all managers, then join back to the employee rows, costing an extra join or a temporary hash map. The insight lets us replace the join with a simple `NOT IN` sub‑query, preserving linear work. This follows the classic “set exclusion” pattern.

## Approach  
1. **Build the exclusion set** – the sub‑query `select employee_id from employees` materializes the set of all current employee identifiers.  
2. **Filter employees** – for each row in `employees` the outer query evaluates two predicates:  
   - `salary < 30000` (numeric comparison).  
   - `manager_id not in (…)` (membership test against the exclusion set).  
   The `WHERE` clause therefore keeps only rows that satisfy both conditions.  
3. **Project the identifier** – `select employee_id` returns just the primary key of the qualifying rows.  
4. **Order the result** – `order by employee_id` guarantees a deterministic ascending order as required.  

**Edge handling** –  
- Rows with `manager_id` `NULL` automatically fail the `not in` test because `NULL` is never equal to any value, so they are excluded (the problem states such employees have no manager).  
- If the table is empty or contains a single row, the sub‑query still returns an empty set or a single identifier, and the outer filter works without special‑case code.  
- The `not in` predicate is deliberately used instead of `<>` or a left‑join because it cleanly expresses “absence in the current employee set” and avoids duplicate rows.

## Dry Run  
**Input table**

| employee_id | name   | manager_id | salary |
|------------|--------|------------|--------|
| 1          | A      | 5          | 25000 |
| 2          | B      | NULL       | 27000 |
| 3          | C      | 1          | 31000 |
| 4          | D      | 6          | 24000 |
| 5          | E      | NULL       | 50000 |
| 6          | F      | NULL       | 40000 |

**Evaluation steps**

| Row | salary < 30000? | manager_id in employee set? | manager_id not in set? | kept? | note |
|-----|-----------------|----------------------------|------------------------|-------|------|
| 1   | ✅               | 5 **is** in set            | ❌                     | no    | manager still present |
| 2   | ✅               | NULL → never true          | ✅ (NULL not in set)   | no    | no manager (excluded by spec) |
| 3   | ❌               | 1 **is** in set            | —                      | no    | salary too high |
| 4   | ✅               | 6 **is** in set            | ❌                     | no    | manager still present |
| 5   | ❌               | NULL → never true          | ✅                     | no    | salary too high |
| 6   | ❌               | NULL → never true          | ✅                     | no    | salary too high |

Since none of the rows satisfy **both** predicates, the result set is empty for this particular data. If we removed row 5 (manager 5) from the table, row 1 would satisfy the conditions and the final output would be `employee_id = 1`.

The final state is the list of `employee_id`s that survived both filters, ordered ascending.

## Complexity  
- **Time:** O(n) – the outer scan touches each of the *n* rows once, and the sub‑query builds a hash‑like set of employee IDs in linear time; the `NOT IN` test is O(1) per row on average.  
- **Space:** O(n) – the sub‑query materializes up to *n* identifiers to support the membership test; no additional structures are allocated beyond that. (The output array is not counted.)

## Solution (MySQL)

```sql
# Write your MySQL query statement below
select employee_id from employees
where salary < 30000 and manager_id not in (select employee_id from employees)
order by employee_id;
```

---

**Runtime** 285 ms (beats 94.3%) · **Memory** 0B (beats 100.0%)

<sub>Synced by AILeetHub on 2026-12-13.</sub>
