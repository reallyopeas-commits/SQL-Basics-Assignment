---Display all movie IDs that appear in the ratings table.
SELECT DISTINCT movie_id
FROM movie_ratings;
--Display movie titles along with their ratings.
SELECT m.title, r.rating
FROM movies m
INNER JOIN movie_ratings r
ON m.id = r.movie_id;
---Display movie titles and their budgets for movies that have ratings
SELECT DISTINCT m.title, m.budget
FROM movies m
INNER JOIN movie_ratings r
ON m.id = r.movie_id;
---Display movies that appear in both Movies and Credits tables
SELECT DISTINCT m.title
FROM movies m
INNER JOIN movie_credits c
ON m.id = c.movie_id;
--Display all movies and their ratings include movies with no ratings

SELECT m.title, r.rating
FROM movies m
LEFT JOIN movie_ratings r
ON m.id = r.movie_id;

--Display movies that have no ratings.

SELECT m.title
FROM movies m
LEFT JOIN movie_ratings r
ON m.id = r.movie_id
WHERE r.movie_id IS NULL;

--Display movie title and average rating.

SELECT m.title, AVG(r.rating) AS AverageRating
FROM movies m
LEFT JOIN movie_ratings r
ON m.id = r.movie_id
GROUP BY m.id, m.title;

---Display all movie IDs from Movies and Ratings, matched where possible
SELECT
    m.id,
    r.movie_id
FROM movies m
FULL OUTER JOIN movie_ratings r
ON m.id = r.movie_id;
--Identify movies that exist in Movies but not in Ratings, and movies that exist in Ratings but not in Movies.
SELECT
    m.id AS MoviesID,
    r.movie_id AS RatingsMovieID
FROM movies m
FULL OUTER JOIN movie_ratings r
ON m.id = r.movie_id
WHERE m.id IS NULL
   OR r.movie_id IS NULL;

 --  Display a list of all movie IDs from Movies and Ratings without duplicates.

SELECT id AS MovieID
FROM dbo.movies

UNION

SELECT movie_id
FROM dbo.movie_ratings;

--Display a list of all movie IDs from Movies and Ratings, including duplicates.

SELECT id AS MovieID
FROM movies
UNION ALL
SELECT movie_id
FROM movie_ratings;

--Display all movie titles and all user IDs in a single column.

SELECT title AS Item
FROM movies
UNION
SELECT CAST(user_id AS VARCHAR(50))
FROM movie_ratings;

--Display movies that have ratings from more than 10 different users.

SELECT
    m.title,
    COUNT(DISTINCT r.user_id) AS TotalUsers
FROM movies m
INNER JOIN movie_ratings r
    ON m.id = r.movie_id
GROUP BY m.id, m.title
HAVING COUNT(DISTINCT r.user_id) > 10;

--Display movies whose average rating is higher than the overall average rating.

SELECT
    m.title,
    AVG(r.rating) AS AverageRating
FROM movies m
INNER JOIN movie_ratings r
    ON m.id = r.movie_id
GROUP BY m.id, m.title
HAVING AVG(r.rating) > (
    SELECT AVG(rating)
    FROM movie_ratings
);

--Display movies that appear in Credits but have no ratings.


SELECT DISTINCT m.title
FROM dbo.movies m
INNER JOIN dbo.movie_credits c
    ON m.id = c.movie_id
LEFT JOIN dbo.movie_ratings r
    ON m.id = r.movie_id
WHERE r.movie_id IS NULL;






