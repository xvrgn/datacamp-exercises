## Average movie ratings

For each movie the average rating, the number of ratings and the number of views has to be reported. Generate a table with meaningful column names.

#### Instructions and Solutions

##### ✅ Instruction 1/4
**Task:** Group the data in the table renting by `movie_id` and report the ID and the average rating.
```sql
-- Calculate average rating per movie
SELECT movie_id, AVG(rating)    
FROM renting
GROUP BY movie_id;
```

##### ✅ Instruction 2/4
**Task:** Add two columns for the number of ratings and the number of movie rentals to the results table. Use alias names `avg_rating`, `number_rating` and `number_renting` for the corresponding columns.
```sql
-- Use as alias avg_rating
-- Add column for number of ratings with alias number_rating
-- Add column for number of movie rentals with alias number_renting
SELECT movie_id, 
       AVG(rating) AS avg_rating, 
       COUNT(rating) AS number_rating,                
       COUNT(renting_id) AS number_renting                 
FROM renting
GROUP BY movie_id;
```

##### ✅ Instruction 3/4
**Task:** Order the rows of the table by the average rating such that it is in decreasing order. Observe what happens to NULL values.
```sql
-- Order by average rating in decreasing order
SELECT movie_id, 
       AVG(rating) AS avg_rating,
       COUNT(rating) AS number_ratings,
       COUNT(*) AS number_renting
FROM renting
GROUP BY movie_id
ORDER BY avg_rating; 
```

##### ✅ Instruction 4/4
**Task:** Which statement is true for the movie with average rating null?

**Possible answers**
1. The number of ratings is 6.
2. The number of movie rentals is zero.
3. The average is null because one of the ratings of the movie is null.
4. The average is null because all of the ratings of the movie are null.

**Answer:** The average is null because all of the ratings of the movie are null. The average is null only if all values are null.