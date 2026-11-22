# 2124. Check if All A's Appears Before All B's

![Easy](https://img.shields.io/badge/Difficulty-Easy-00b8a3?style=flat-square) [Open on LeetCode](https://leetcode.com/problems/check-if-all-as-appears-before-all-bs/)

`String`

## Intuition  
The whole condition collapses to a single forbidden pattern: the moment a `'b'` is followed by an `'a'` the requirement is broken. Therefore the string is valid **iff** the substring `"ba"` never appears. A naïve solution would iterate once, remember whether we have already seen a `'b'`, and then reject any later `'a'`. That extra state and the branch logic are unnecessary because Java’s `String.contains` already performs a linear scan for a given pattern. By checking `s.contains("ba")` we eliminate the explicit state‑tracking pass, turning the problem into a simple substring‑search.

## Approach  
1. **Invoke substring search** – Call `s.contains("ba")`.  
   *Exit condition*: The internal scan stops as soon as it either finds the two‑character pattern `"ba"` or reaches the end of the string without a match.  
   *Invariant*: After examining characters up to index `i`, no occurrence of `"ba"` has been seen in the prefix `s[0..i]`.  
2. **Negate the result** – Return `!s.contains("ba")`.  
   If the scan found `"ba"` the method returns `false`; otherwise it returns `true`.  
   *Edge handling*: For strings of length 1 the scan never enters the two‑character comparison loop, so `contains` returns `false` and the final answer is `true`, which matches the definition (no `'a'` can appear after a `'b'`). The code also works for all‑`'a'` or all‑`'b'` strings because the forbidden pattern never occurs.

## Dry Run  

**Input**: `s = "abab"`  

| iteration (i) | examined pair | `s.contains("ba")` state | note |
|---------------|---------------|--------------------------|------|
| 0             | `s[0..1]="ab"`| not found                | first pair is safe |
| 1             | `s[1..2]="ba"`| found → returns `true`   | forbidden pattern detected |
| –             | –             | method returns `!true` = `false` | final answer is `false` |

The scan stops at `i = 1` because `"ba"` is discovered, so the method correctly reports that not all `'a'`s precede all `'b'`s.

**Input**: `s = "aaabbb"` (for completeness)  

| iteration (i) | examined pair | `s.contains("ba")` state | note |
|---------------|---------------|--------------------------|------|
| 0‑4           | `"aa","aa","ab","bb","bb"` | never found | loop finishes without match |
| –             | –             | method returns `!false` = `true` | all `'a'`s are before `'b'`s |

## Complexity  
- **Time:** `O(n)` – `contains` scans the string at most once, advancing one character per iteration; it stops early if `"ba"` is found.  
- **Space:** `O(1)` – only a few primitive variables are used internally; no additional data structures proportional to `n` are allocated (the output boolean is excluded).

## Solution (Java)

```java
class Solution {
    public boolean checkString(String s) {
        return !s.contains("ba");
    }
}
```

---

**Runtime** 0 ms (beats 100.0%) · **Memory** 42.3 MB (beats 83.0%)

<sub>Synced by AILeetHub on 2026-11-22.</sub>
