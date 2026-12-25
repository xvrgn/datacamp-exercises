-- Select movie IDs with more than 5 views
SELECT movie_id
FROM renting
GROUP BY movie_id
HAVING COUNT(movie_id) > 5;

-- Select movie IDs from the inner query
SELECT *
FROM movies
WHERE movie_id IN
      (SELECT movie_id
       FROM renting
       GROUP BY movie_id
       HAVING COUNT(movie_id) > 5);

-- Select all customers with more than 10 movie rentals
SELECT *
FROM customers
WHERE customer_id IN
      (SELECT customer_id
       FROM renting
       GROUP BY customer_id
       HAVING COUNT(customer_id) > 10);

-- Calculate the total average rating
SELECT avg(rating)
FROM renting

-- Select movie IDs and calculate the average rating
-- Of movies with rating above average
SELECT movie_id, AVG(rating)
FROM renting
GROUP BY movie_id
HAVING AVG(rating) >
       (SELECT AVG(rating)
        FROM renting);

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

-- Count movie rentals of customer 45
SELECT COUNT(*)
FROM renting
WHERE customer_id = 45;

-- Select customers with less than 5 movie rentals
SELECT *
FROM customers as c
WHERE 5 >
      (SELECT count(*)
       FROM renting as r
       WHERE r.customer_id = c.customer_id);

-- Calculate the minimum rating of customer with ID 7
SELECT MIN(rating)
FROM renting
WHERE customer_id = 7;

-- Select all customers with a minimum rating smaller than 4
SELECT *
FROM customers AS c
WHERE 4 >
      (SELECT MIN(rating)
       FROM renting AS r
       WHERE r.customer_id = c.customer_id);

-- Select all movies with more than 5 ratings
SELECT *
FROM movies AS m
WHERE 5 <
      (SELECT COUNT(rating)
       FROM renting AS r
       WHERE r.movie_id = m.movie_id);

-- Select all movies with an average rating higher than 8
SELECT *
FROM movies AS m
WHERE 8 <
      (SELECT AVG(rating)
       FROM renting AS r
       WHERE r.movie_id = m.movie_id);

-- Select all records of movie rentals from customer with ID 115
SELECT *
FROM renting AS r
WHERE customer_id = 11.5

-- Exclude those with null ratings
SELECT *
FROM renting
WHERE rating IS NOT NULL
  AND customer_id = 115;

-- Exclude null ratings and select all ratings from customer with ID 1
SELECT *
FROM renting
WHERE rating IS NOT NULL
  AND customer_id = 1;

-- Select all customers with at least one rating
SELECT *
FROM customers AS c
WHERE EXISTS
    (SELECT *
     FROM renting AS r
     WHERE rating IS NOT NULL
       AND r.customer_id = c.customer_id);


-- Select the records from the table `actsin` of all actors who play in a Comedy
SELECT *
FROM actsin AS ai
LEFT JOIN movies AS m
ON ai.movie_id = m.movie_id
WHERE m.genre = 'Comedy';

-- Select only the actor with ID 1
SELECT *
FROM actsin AS ai
LEFT JOIN movies AS m
ON m.movie_id = ai.movie_id
WHERE m.genre = 'Comedy'
  AND ai.actor_id = 1;

SELECT *
FROM actors AS a
WHERE EXISTS
    (SELECT *
     FROM actsin AS ai
     LEFT JOIN movies AS m
     ON m.movie_id = ai.movie_id
     WHERE m.genre = 'Comedy'
       AND ai.actor_id = a.actor_id);

-- Report the nationality and the number of actors for each nationality
SELECT a.nationality, COUNT(*)
FROM actors AS a
WHERE EXISTS
    (SELECT ai.actor_id
     FROM actsin AS ai
     LEFT JOIN movies AS m
     ON m.movie_id = ai.movie_id
     WHERE m.genre = 'Comedy'
       AND ai.actor_id = a.actor_id)
GROUP BY a.nationality;

-- Report the name, nationality and the year of birth
-- Of all actors who are not from the USA
SELECT name, nationality, year_of_birth
FROM actors
WHERE nationality <> 'USA';

-- Born after 1990
SELECT name,
       nationality,
       year_of_birth
FROM actors
WHERE year_of_birth > 1990;

-- Select all actors who are not from the USA and all actors who are born after 1990
SELECT name, nationality, year_of_birth
FROM actors
WHERE nationality <> 'USA'
UNION
SELECT name, nationality, year_of_birth
FROM actors
WHERE year_of_birth > 1990;

-- Select all actors who are not from the USA and who are also born after 1990
SELECT name, nationality, year_of_birth
FROM actors
WHERE nationality <> 'USA'
INTERSECT
SELECT name, nationality, year_of_birth
FROM actors
WHERE year_of_birth > 1990;

-- Select the IDs of all dramas
SELECT movie_id
FROM movies
WHERE genre = 'Drama';

-- Select the IDs of all movies with average rating higher than 9
SELECT movie_id, AVG(rating)
FROM renting
GROUP BY movie_id
HAVING AVG(rating) > 9;

-- Select the IDs of all dramas with average rating higher than 9
SELECT movie_id
FROM movies
WHERE genre = 'Drama'
INTERSECT
SELECT movie_id
FROM renting
GROUP BY movie_id
HAVING AVG(rating)>9;

-- Select all movies of genre drama with average rating higher than 9
SELECT *
FROM movies
WHERE movie_id IN
      (SELECT movie_id
       FROM movies
       WHERE genre = 'Drama'
       INTERSECT
       SELECT movie_id
       FROM renting
       GROUP BY movie_id
       HAVING AVG(rating)>9);

