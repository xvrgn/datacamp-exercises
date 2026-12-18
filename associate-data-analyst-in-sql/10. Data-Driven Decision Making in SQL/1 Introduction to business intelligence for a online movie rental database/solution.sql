-- the number of customers from each country
SELECT country, COUNT(*)
FROM customers
GROUP BY country
ORDER BY COUNT(*) DESC;

-- The average rating of a movie
SELECT ROUND(AVG(rating), 2)
FROM renting;

-- The number of movies with the actor Daniel Radcliffe
SELECT name, COUNT(movie_id)
FROM actors
         LEFT JOIN actsin
                   USING(actor_id)
GROUP BY name
HAVING name = 'Daniel Radcliffe';

-- select all columns from renting
SELECT *
FROM renting;

-- Select all columns needed to compute the average rating per movie
SELECT movie_id, rating
FROM renting;

-- Movies rented on October 9th, 2018
SELECT *
FROM renting
WHERE date_renting = '2018-10-09';

-- from beginning April 2018 to end August 2018
SELECT *
FROM renting
WHERE date_renting BETWEEN '2018-04-01' AND '2018-08-31';

-- Order by recency in decreasing order
SELECT *
FROM renting
WHERE date_renting BETWEEN '2018-04-01' AND '2018-08-31'
ORDER BY date_renting DESC;

-- All genres except drama
SELECT *
FROM movies
WHERE genre <> 'Drama';

-- Select all movies with the given titles
SELECT *
FROM movies
WHERE title IN ('Showtime', 'Love Actually', 'The Fighter');

-- Order the movies by increasing renting price
SELECT *
FROM movies
ORDER BY renting_price;

-- Renting in 2018
SELECT *
FROM renting
WHERE date_renting BETWEEN '2018-01-01' AND '2018-12-31'

-- Rating exists
SELECT *
FROM renting
WHERE date_renting BETWEEN '2018-01-01' AND '2018-12-31'
  AND rating IS NOT NULL;

-- Count the total number of customers born between 1980-01-01 and 1989-12-31
SELECT COUNT(*)
FROM customers
WHERE date_of_birth BETWEEN '1980-01-01' AND '1989-12-31';

-- Count the total number of customers from Germany
SELECT COUNT(*)
FROM customers
WHERE country = 'Germany';

-- Count the number of countries
SELECT COUNT(DISTINCT country)
FROM customers;

-- Select all records of the movie with ID 25
SELECT *
FROM renting
WHERE movie_id = 25;

-- Calculate the minimum, maximum, average, and the number of ratings
SELECT MIN(rating) AS min_rating,
       MAX(rating) AS max_rating,
       AVG(rating) AS avg_rating,
       COUNT(rating) AS number_ratings
FROM renting
WHERE movie_id = 25;

-- Select all records of movie rentals since January 1st 2019
SELECT *
FROM renting
WHERE date_renting >= '2019-01-01' ;

-- Count the total number of rented movies and add the average rating
SELECT COUNT(*), AVG(rating)
FROM renting
WHERE date_renting >= '2019-01-01';

SELECT COUNT(*) AS number_renting, AVG(rating) AS average_rating
FROM renting
WHERE date_renting >= '2019-01-01';

-- Add the total number of ratings here.
SELECT
    COUNT(*) AS number_renting,
    AVG(rating) AS average_rating,
    COUNT(rating) AS number_ratings
FROM renting
WHERE date_renting >= '2019-01-01';

