-- 185. Department Top Three Salaries
-- Difficulty: Hard | dialect: mySQL
-- Concepts: window_functions, DENSE_RANK()
-- Link: https://leetcode.com/problems/department-top-three-salaries/


-- DESCRIPTION
/* An employee database is comprised of two tables with information on salary, department, and name 
for each employee. The employer is interested in the highest earners from each department. The criteria for
a "high earner" is an employee who earns within the top 3 highest unique salaries of their department. 

Write a query that finds the top 3 highest earners from each department. 

Table: Employee

+--------------+---------+
| Column Name  | Type    |
+--------------+---------+
| id           | int     |
| name         | varchar |
| salary       | int     |
| departmentId | int     |
+--------------+---------+
id is the primary key (column with unique values) for this table.
departmentId is a foreign key (reference column) of the ID from the Department table.
Each row of this table indicates the ID, name, and salary of an employee. It also contains the ID of their department.
 

Table: Department

+-------------+---------+
| Column Name | Type    |
+-------------+---------+
| id          | int     |
| name        | varchar |
+-------------+---------+
id is the primary key (column with unique values) for this table.
Each row of this table indicates the ID of a department and its name.

*/

-- SOLUTION

SELECT 
    d.name AS Department, 
    e.name AS Employee,
    e.salary AS Salary 
FROM department d
    JOIN 
    ( SELECT 
        name,
        salary,
        departmentId,
        DENSE_RANK() OVER (PARTITION BY departmentId ORDER BY salary DESC) AS salaryRnk
        FROM employee
    ) AS e
ON
    d.id = e.departmentId
WHERE salaryRnk <= 3;

-- EXPLANATION
/* From the subquery in the JOIN statement, we are able to group salaries by department, order them, and then 
rank them with DENSE_RANK().The use of DENSE_RANK() here as it doesn't skip ties, which ensures
unique salaries per employee. Moving to the outer query, we are able to select on name, department, and salary as we have already 
have both tables. From there, we introduce a WHERE clause that calls upon our salaryRnk column to get the top 3 
salaries from each department. 