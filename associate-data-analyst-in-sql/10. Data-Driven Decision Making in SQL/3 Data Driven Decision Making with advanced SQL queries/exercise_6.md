## Movies and ratings with correlated queries

Report a list of movies that received the most attention on the movie platform, (i.e. report all movies with more than 5 ratings and all movies with an average rating higher than 8).

#### Instructions and Solutions

##### ✅ Instruction 1/2
**Task:** Select all movies with more than 5 ratings. Use the first letter of the table as an alias.
```sql
-- Select all movies with more than 5 ratings
SELECT *
FROM movies AS m
WHERE 5 < 
	(SELECT COUNT(rating)
	FROM renting AS r
	WHERE r.movie_id = m.movie_id);
```

##### ✅ Instruction 2/2
**Task:** Select all movies with an average rating higher than 8.
```sql
-- Select all movies with an average rating higher than 8
SELECT *
FROM movies AS m
WHERE 8 < 
	(SELECT AVG(rating)
	FROM renting AS r
	WHERE r.movie_id = m.movie_id);
```
