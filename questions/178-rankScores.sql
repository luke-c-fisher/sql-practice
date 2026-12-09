-- 178. Rank Scores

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

SELECT score, dense_rank() OVER (
    ORDER BY score DESC
    ) AS `rank`
FROM scores;

-- EXPLANATION 
/* The above solution demonstrates the use of dense_rank() to eliminate gaps in the ranks and 
to assign the same rank to equal scores . As opposed to the standard rank() function, dense_rank() doesn't
skips gaps, and ensures that the next consecutive integer value is represented. To ensure that the scores are
ranked in descending order, we use the order by clause along with the desc keyword. */
