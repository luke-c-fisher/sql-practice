-- 178. Rank Scores
-- Difficulty: Medium | Dialect: mySQL
-- Concepts: window_functions, DENSE_RANK()
-- Link: https://leetcode.com/problems/rank-scores/description/


-- DESCRIPTION 
/* A table consisting of ids with corresponding scores must be ordered by
rank according to the following criteria:
    1. The scores should be ranked from the highest to the lowest.
    2. If there is a tie between two scores, both should have the same ranking.
    3. After a tie, the next ranking number should be the next consecutive integer value. 
       In other words, there should be no holes between ranks. */

-- Table: Scores
-- +-------------+---------+
-- | Column Name | Type    |
-- +-------------+---------+
-- | id          | int     |
-- | score       | decimal |
-- +-------------+---------+
/* id is the primary key (column with unique values) for this table.
Each row of this table contains the score of a game. Score is a floating point value with two decimal places. */

-- SOLUTION

SELECT score, DENSE_RANK() OVER (
    ORDER BY score DESC
    ) AS `rank`
FROM scores;

-- EXPLANATION 
/* DENSE_RANK() gives tied scores the same rank while keeping the next rank consecutive.
Unlike RANK(), which leaves gaps in ranks, DENSE_RANK() goes to the next consecutive integer after a tie. 
To ensure that the scores are ranked in descending order, we used the ORDER BY by clause along with the DESC keyword. */
