## Movies with rating above average

For the advertising campaign your manager also needs a list of popular movies with high ratings. Report a list of movies with rating above average.

#### Instructions and Solutions

##### ✅ Instruction 1/3
**Task:** Calculate the average over all ratings.
```sql
-- Calculate the total average rating
SELECT avg(rating)
FROM renting
```

##### ✅ Instruction 2/3
**Task:** Select movie IDs and calculate the average rating of movies with rating above average.
```sql
-- Select movie IDs and calculate the average rating
-- Of movies with rating above average 
SELECT movie_id, AVG(rating)
FROM renting
GROUP BY movie_id
HAVING AVG(rating) >
	(SELECT AVG(rating)
	FROM renting);
```

##### ✅ Instruction 3/3
**Task:** The advertising team only wants a list of movie titles. Report the movie titles of all movies with average rating higher than the total average.
```sql
-- Report the movie titles of all movies with average rating higher than the total average
SELECT title 
FROM movies
WHERE movie_id IN
	(SELECT movie_id
	 FROM renting
     GROUP BY movie_id
     HAVING AVG(rating) > 
		(SELECT AVG(rating)
		 FROM renting));
```