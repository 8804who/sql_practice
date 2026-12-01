WITH UserCount AS (
    SELECT 
        ROW_NUMBER() OVER (ORDER BY COUNT(name) DESC, us.name ASC) AS rn,
        us.name
    FROM MovieRating mr
    INNER JOIN Users us ON mr.user_id = us.user_id
    GROUP BY us.name
), MovieRatingAvg AS (
    SELECT 
        ROW_NUMBER() OVER (ORDER BY AVG(rating) DESC, mv.title ASC) AS rn, 
        title
    FROM Movies mv
    INNER JOIN (SELECT * FROM MovieRating WHERE created_at BETWEEN '2020-02-01' AND '2020-02-29') mr ON mv.movie_id = mr.movie_id
    GROUP BY mv.title
)
SELECT (
    SELECT name as results
    FROM UserCount
    WHERE rn = 1
)  UNION ALL
(
    SELECT title as results
    FROM MovieRatingAvg
    WHERE rn = 1
) 
