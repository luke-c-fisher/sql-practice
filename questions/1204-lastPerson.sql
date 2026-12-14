--- 1204. Last Person to Fit in the Bus
--- Difficulty: medium | dialect: mySql
--- Concepts: window functions, subqueries, self-joins
--- Link: https://leetcode.com/problems/last-person-to-fit-in-the-bus/

--- DESCRIPTION 
/* A table of bus riders is given, including name, weight (kg), and the order that they board the bus. 
The weight limit for the bus is 1000 kg.

Write a query that ensures the weight limit is met and return the name of the last person to board
without exceeding this limit */

-- SOLUTION

SELECT q.person_name FROM
    (SELECT 
        person_id, 
        person_name, 
        weight, 
        SUM(weight) OVER(ORDER BY turn) AS total_weight 
        FROM queue
    ) AS q
JOIN queue ON q.person_id = queue.person_id
WHERE total_weight <= 1000
ORDER BY turn DESC
LIMIT 1;

--- EXPLANATION 
/* Similar to the previous solutions, we use a subquery to meet a particular condition, which we then
wrap in an outer query to return the expected result. In this case, we use a SUM function along with an OVER() modifier
to calculate the total weight among passengers for each turn. We then use a self-join to create a copy of this subquery,
using it as a filter for our outer-query. Using WHERE, ORDER BY, and LIMIT clauses we are able to isolate and return the last
person before the total weight exceeds 1000 kg. */