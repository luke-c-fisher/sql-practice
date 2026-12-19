# LeetCode Solutions 
SQL solutions and explanations for leetCode questions featuring advanced SQL topics like window functions, CTEs, and self-joins. 

## Skills Demonstrated
- SQL: self-joins, window functions, CTEs, date functions
- Languages: MySQL

## Problem Index 

| # | Problem | Difficulty | Topics | Solution |
|---|---------|------------|--------|----------|
| 178 | Rank Scores | Medium | window_functions, DENSE_RANK() | [SQL](questions/178-rankScores.sql) |
| 185 | Department Top Three Salaries | Hard | window_functions, DENSE_RANK() | [SQL](questions/185-deptSalaries.sql) |
| 1204 | Last Person to Fit in the Bus | Medium | window functions, subqueries, self-joins | [SQL](questions/1204-lastPerson.sql) |
| 1321 | Restaurant Growth | Medium | Self-join, aggregation, date functions | [SQL](questions/1321-restaurantGrowth.sql) |

## Repo Structure

```text

├── README.md
└── questions
    ├── 1204-lastPerson.sql
    ├── 1321-restaurantGrowth.sql
    ├── 178-rankScores.sql
    └── 185-deptSalaries.sql

```

# Per-Problem Template

# [1321]. [Restaurant Growth]

- **Difficulty:** medium
- **Concepts:** self-joins, date functions 
- **Link:** [URL]( https://leetcode.com/problems/restaurant-growth/?envType=problem-list-v2&envId=0uwh6gig)

## Problem Summary

A restaurant owner is considering an expansion. They need to use revenue data to calculate a moving average and sum from customer sales in a 7 day time frame. Assuming at least one sale per day, build a query to calculate this moving sum and average. 

## Data table

```
Table: Customer

+---------------+---------+
| Column Name   | Type    |
+---------------+---------+
| customer_id   | int     |
| name          | varchar |
| visited_on    | date    |
| amount        | int     |
+---------------+---------+
```
customer_id and visited_on are the primary keys for this table.

## Approach

Use a self-join on the customer table along with a DATEDIFF() function to get a 7 day window of the data. Follow this with a HAVING clause to ensure 7 distinct days are considered, collapsing instances that don't honor this. Finish by using the SUM() function to get the total sales as well as SUM() divided by 7 to get the average for each time period. 

## Solution

```sql

SELECT a.visited_on, SUM(amount) AS amount,
ROUND((SUM(amount)/7),2) AS average_amount
FROM (SELECT DISTINCT visited_on FROM Customer) a JOIN Customer b
ON DATEDIFF(a.visited_on, b.visited_on) BETWEEN 0 AND 6
GROUP BY a.visited_on
HAVING COUNT(DISTINCT b.visited_on) = 7
ORDER BY a.visited_on;

```

## Query Breakdown

1. **SELECT a.visited_on, SUM(amount) AS amount,
ROUND((SUM(amount)/7),2) AS average_amount:** Calculate the total sum and average for the sale data, using visited_on from table a for dates. 
2. **FROM (SELECT DISTINCT visited_on FROM Customer) a JOIN Customer b:** Get distinct 'anchor' dates from table a to ensure no duplicate sales are counted, inflating the sum and average for each day. Table b represents the rest of the data, including customer information and sales. 
3. **ON DATEDIFF(a.visited_on, b.visited_on) BETWEEN 0 AND 6:** On clause that serves as the center of the query, allowing a comparison in DATEDIFF() that takes the 'anchor' dates in table a and compares them against data in table b over a 7 day period. 
4. **GROUP BY a.visited_on** Ensures that the dates featured in the result are not duplicates.
5. **HAVING COUNT(DISTINCT b.visited_on) = 7** Ensures that 7 days precede the dates returned by table b, upholding the correct time frame established in the join clause.
6. **ORDER BY a.visited_on** Sorts dates to be in ascending order.  

## Worked Example

**Input:**

| customer_id | name    | visited_on | amount |
| ----------- | ------- | ---------- | ------ |
| 1           | Jhon    | 2019-01-01 | 100    |
| 2           | Daniel  | 2019-01-02 | 110    |
| 3           | Jade    | 2019-01-03 | 120    |
| 4           | Khaled  | 2019-01-04 | 130    |
| 5           | Winston | 2019-01-05 | 110    |
| 6           | Elvis   | 2019-01-06 | 140    |
| 7           | Anna    | 2019-01-07 | 150    |
| 8           | Maria   | 2019-01-08 | 80     |
| 9           | Jaze    | 2019-01-09 | 110    |
| 1           | Jhon    | 2019-01-10 | 130    |
| 3           | Jade    | 2019-01-10 | 150    |

**Output:**

| visited_on | amount | average_amount |
| ---------- | ------ | -------------- |
| 2019-01-07 | 860    | 122.86         |
| 2019-01-08 | 840    | 120            |
| 2019-01-09 | 840    | 120            |
| 2019-01-10 | 1000   | 142.86         |