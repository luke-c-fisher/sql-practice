
-- 1321. Restaurant Growth
-- Difficulty: medium | dialect: mySql
-- Concepts: self-joins
-- link: https://leetcode.com/problems/restaurant-growth/?envType=problem-list-v2&envId=0uwh6gig

-- DESCRIPTION
/* A restaurant is considering an expansion. In order to do so, the owner
needs a moving average of revenue data across a fixed time frame of seven days (i.e., 
the current day plus six days prior) Build a query that returns a moving sum along with a 
moving average for each seven-day period. 
*/

-- SOLUTION

SELECT a.visited_on, SUM(amount) AS amount,
ROUND((SUM(amount)/7),2) AS average_amount
FROM (SELECT DISTINCT visited_on FROM Customer) a JOIN Customer b
ON DATEDIFF(a.visited_on, b.visited_on) BETWEEN 0 AND 6
GROUP BY a.visited_on
HAVING COUNT(DISTINCT b.visited_on) = 7
ORDER BY a.visited_on;

-- EXPLANATION
/* The solution primarily relies on a self-join as well as the DATEDIFF() function to create the 
seven-day time frame for calculating both the total and average revenue for the restaurant. 
Starting with the SELECT statement containing the initial FROM clause, we use distinct on the visited_on
column to ensure one row per one visit. This prevents the possibility of an inflated sum from multiple visits in one day.
Moving on, we have the DATEDIFF() function, which acts as the core of the query. It is able to leverage our 
self-join by using the distinct dates created in table a against the data in table b, which represents all transactions up
until a date represented by table a. the seven day rule is then upheld by the HAVING clause which ensures that there are
seven days preceding the dates in table b. Using the GROUP BY clause, we are finally able to collapse the data such that 
each row represents a seven day period. */