## Ratings of movie 25

The movie ratings give us insight into the preferences of our customers. Report summary statistics, such as the minimum, maximum, average, and count, of ratings for the movie with ID 25.

#### Instructions and Solutions

##### ✅ Instruction 1/1
**Task 1:** Select all movie rentals of the movie with movie_id 25 from the table renting.
```sql
-- Select all records of the movie with ID 25
SELECT *
FROM renting
WHERE movie_id = 25;
```

**Task 2:** For those records, calculate the minimum, maximum and average rating and count the number of ratings for this movie.
```sql
-- Calculate the minimum, maximum, average, and the number of ratings
SELECT MIN(rating) AS min_rating,
	   MAX(rating) AS max_rating,
	   AVG(rating) AS avg_rating,
	   COUNT(rating) AS number_ratings
FROM renting
WHERE movie_id = 25; 
```