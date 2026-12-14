[20\. Valid Parentheses](https://leetcode.com/problems/valid-parentheses/)

Easy

Topics: String, Stack, Bracket Sequences

Given a string `s` containing just the characters `'('`, `')'`, `'{'`, `'}'`, `'['` and `']'`, determine if the input string is valid.

An input string is valid if:

1.  Open brackets must be closed by the same type of brackets.
2.  Open brackets must be closed in the correct order.
3.  Every close bracket has a corresponding open bracket of the same type.

 

**Example 1:**

<div class="example-block">

**Input:** <span class="example-io">s = "()"</span>

**Output:** <span class="example-io">true</span>

</div>

**Example 2:**

<div class="example-block">

**Input:** <span class="example-io">s = "()\[\]{}"</span>

**Output:** <span class="example-io">true</span>

</div>

**Example 3:**

<div class="example-block">

**Input:** <span class="example-io">s = "(\]"</span>

**Output:** <span class="example-io">false</span>

</div>

**Example 4:**

<div class="example-block">

**Input:** <span class="example-io">s = "(\[\])"</span>

**Output:** <span class="example-io">true</span>

</div>

**Example 5:**

<div class="example-block">

**Input:** <span class="example-io">s = "(\[)\]"</span>

**Output:** <span class="example-io">false</span>

</div>

 

**Constraints:**

- `1 <= s.length <= 10`<sup>`4`</sup>
- `s` consists of parentheses only `'()[]{}'`.

## Hints

1. Use a stack of characters.
2. When you encounter an opening bracket, push it to the top of the stack.
3. When you encounter a closing bracket, check if the top of the stack was the opening for it. If yes, pop it from the stack. Otherwise, return false.
