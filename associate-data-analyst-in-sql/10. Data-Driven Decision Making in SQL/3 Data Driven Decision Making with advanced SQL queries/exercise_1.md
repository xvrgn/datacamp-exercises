## Often rented movies

Your manager wants you to make a list of movies excluding those which are hardly ever watched. This list of movies will be used for advertising. List all movies with more than 5 views using a nested query which is a powerful tool to implement selection conditions.

#### Instructions and Solutions

##### ✅ Instruction 1/2
**Task:**  Select all movie IDs which have more than 5 views.
```sql
-- Select movie IDs with more than 5 views
SELECT movie_id
FROM renting
GROUP BY movie_id
HAVING COUNT(movie_id) > 5;
```
##### ✅ Instruction 2/2
**Task:** Select all information about movies with more than 5 views.
```sql
-- Select movie IDs from the inner query
SELECT *
FROM movies
WHERE movie_id IN 
    (SELECT movie_id
    FROM renting
    GROUP BY movie_id
    HAVING COUNT(movie_id) > 5);
```