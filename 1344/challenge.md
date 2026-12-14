[1344\. Angle Between Hands of a Clock](https://leetcode.com/problems/angle-between-hands-of-a-clock/)

Medium

Topics: Math

Given two numbers, `hour` and `minutes`, return *the smaller angle (in degrees) formed between the* `hour` *and the* `minute` *hand*.

Answers within `10`<sup>`-5`</sup> of the actual value will be accepted as correct.

 

**Example 1:**

<img src="https://assets.leetcode.com/uploads/2019/12/26/sample_1_1673.png" style="width: 300px; height: 296px;" />


    Input: hour = 12, minutes = 30
    Output: 165

**Example 2:**

<img src="https://assets.leetcode.com/uploads/2019/12/26/sample_2_1673.png" style="width: 300px; height: 301px;" />


    Input: hour = 3, minutes = 30
    Output: 75

**Example 3:**

<img src="https://assets.leetcode.com/uploads/2019/12/26/sample_3_1673.png" style="width: 300px; height: 301px;" />


    Input: hour = 3, minutes = 15
    Output: 7.5

 

**Constraints:**

- `1 <= hour <= 12`
- `0 <= minutes <= 59`

## Hints

1. The tricky part is determining how the minute hand affects the position of the hour hand.
2. Calculate the angles separately then find the difference.
