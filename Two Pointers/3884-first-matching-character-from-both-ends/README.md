# 3884. First Matching Character From Both Ends

![Easy](https://img.shields.io/badge/Difficulty-Easy-00b8a3?style=flat-square) [Open on LeetCode](https://leetcode.com/problems/first-matching-character-from-both-ends/)

`Two Pointers` · `String`

## Intuition  
If we walk simultaneously from the leftmost and rightmost characters, after each step the left pointer has visited exactly the indices that could possibly be the answer, while the right pointer mirrors it. The moment the two characters match, the left index is the smallest possible because we never skip a smaller index. A naïve solution would compare every i with n‑i‑1 in two separate loops, costing O(n²) or require extra storage for pre‑computed pairs. The observation that the two pointers converge eliminates any extra passes or auxiliary data structures. This is the classic two‑pointer pattern for symmetric scans.

## Approach  
1. **Initialize** `left = 0` and `right = s.length() - 1`.  
2. **Loop condition** `while (left <= right)`. The invariant: all indices `< left` have already been checked and failed, and `right` always points to the symmetric counterpart of `left`.  
3. **Check equality**: if `s.charAt(left) == s.charAt(right)`, return `left` immediately – it is the smallest matching index by construction.  
4. **Advance**: `left++` and `right--` to examine the next outer‑in pair.  
5. **Termination**: the loop exits when `left` passes `right`, meaning every symmetric pair has been examined without a match. Return `-1`.  
   *Edge cases*:  
   - For a single‑character string, `left == right` initially, the comparison succeeds and returns `0`.  
   - For even length strings, the final comparison occurs when `left == right + 1`; the loop stops without accessing out‑of‑bounds.  
   - The condition uses `<=` rather than `<` to ensure the middle character (when length is odd) is compared to itself, satisfying the problem’s definition that a character matches its mirror at the centre.

## Dry Run  
**Input:** `s = "abcacbd"` (n = 7)

| iteration | left | right | s[left] | s[right] | note                     |
|-----------|------|-------|---------|----------|--------------------------|
| 1         | 0    | 6     | a       | d        | a ≠ d → advance          |
| 2         | 1    | 5     | b       | b        | match → return left = 1 |

The loop stops after the second iteration because the characters at positions 1 and 5 are equal. The algorithm returns `1`, which is the smallest index satisfying the condition.

## Complexity  
- **Time:** O(n) – each iteration moves `left` one step forward and `right` one step backward, so at most ⌈n/2⌉ comparisons are performed.  
- **Space:** O(1) – only a few integer variables are used; the output integer does not count toward extra space.

## Solution (Java)

```java
class Solution {
    public int firstMatchingIndex(String s) {
        int left = 0;
        int right = s.length() - 1;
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

**Runtime** 1 ms (beats 81.3%) · **Memory** 43.1 MB (beats 28.4%)

<sub>Synced by AILeetHub on 2026-12-04.</sub>
