# 3884. First Matching Character From Both Ends

![Easy](https://img.shields.io/badge/Difficulty-Easy-00b8a3?style=flat-square) [Open on LeetCode](https://leetcode.com/problems/first-matching-character-from-both-ends/)

`Two Pointers` · `String`

## Intuition  
The key observation is that the pair of indices we need to compare always move symmetrically toward the centre: after `k` steps the left pointer has visited `k` positions from the start while the right pointer has visited `k` positions from the end, so every possible `(i, n‑i‑1)` pair is examined exactly once. A naïve solution would scan all `i` from `0` to `n‑1` and compute `n‑i‑1` each time, which is still O(n) but repeats the same arithmetic and makes the loop harder to reason about. By advancing two pointers inward simultaneously we eliminate the extra arithmetic and guarantee a single linear pass. This is the classic **two‑pointer** pattern for symmetric traversal.

## Approach  
1. Compute `n = s.length()`.  
2. Initialise `left = 0` and `right = n‑1`. These pointers denote the current symmetric positions.  
3. **Loop condition:** `while (left <= right)`. The invariant is: all indices `< left` have already been compared with their mirrored counterpart and failed; likewise, all indices `> right` have been discarded.  
4. Inside the loop, compare `s.charAt(left)` with `s.charAt(right)`.  
   - If they are equal, the invariant guarantees that `left` is the smallest index satisfying the requirement, so `return left`.  
5. If not equal, move the pointers inward: `left++` and `right--`. This preserves the invariant because the next unchecked pair is exactly the next symmetric positions.  
6. When the loop exits (`left > right`), every possible pair has been examined without a match, so `return -1`.  

**Edge‑case handling:**  
- For a single‑character string (`n == 1`) the initial condition `left == right` holds, the characters are trivially equal, and the algorithm returns `0`.  
- For an even length, the loop stops after the two middle positions have been compared; for an odd length it also checks the centre element against itself, which is required by the problem statement.  
- The `<=` in the loop guard is essential: it allows the centre comparison when `left == right`. Using `<` would skip that case and incorrectly return `-1` for odd‑length strings where the centre character matches itself.

## Dry Run  

**Input:** `s = "abcacbd"` (n = 7)

| Iter | left | right | s[left] | s[right] | Action |
|------|------|-------|---------|----------|--------|
| 1    | 0    | 6     | a       | d        | not equal → left=1, right=5 |
| 2    | 1    | 5     | b       | b        | equal → return **1** |

The loop terminates after the second iteration because the characters match, and `left` (1) is the smallest index with `s[i] == s[n‑i‑1]`.

## Complexity  
- **Time:** O(n) – the while loop advances the two pointers together, performing at most `⌈n/2⌉` iterations, each O(1).  
- **Space:** O(1) – only a few integer variables (`left`, `right`, `n`) are used, independent of input size.

## Solution (Java)

```java
class Solution {
    public int firstMatchingIndex(String s) {
        int n = s.length();
        int left = 0;
        int right = n - 1;
        while(left <= right){
            if(s.charAt(left) == s.charAt(right)){
                return left;
            }
            left++;
            right--;
        }
        return -1;
    }
}
```

---

**Runtime** 1 ms (beats 81.3%) · **Memory** 43.1 MB (beats 39.4%)

<sub>Synced by AILeetHub on 2026-12-04.</sub>
