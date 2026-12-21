-- For each country report the earliest date when an account was created
SELECT country, MIN(date_account_start) AS first_account
FROM customers
GROUP BY country
ORDER BY first_account;

-- Calculate average rating per movie
SELECT movie_id, AVG(rating)
FROM renting
GROUP BY movie_id;

-- Use as alias avg_rating
-- Add column for number of ratings with alias number_rating
-- Add column for number of movie rentals with alias number_renting
SELECT movie_id,
       AVG(rating) AS avg_rating,
       COUNT(rating) AS number_rating,
       COUNT(renting_id) AS number_renting
FROM renting
GROUP BY movie_id;

-- Order by average rating in decreasing order
SELECT movie_id,
       AVG(rating) AS avg_rating,
       COUNT(rating) AS number_ratings,
       COUNT(*) AS number_renting
FROM renting
GROUP BY movie_id
ORDER BY avg_rating;

-- Report the customer_id, average rating, number of ratings per customer,
-- and number of movie rentals per customer
SELECT customer_id, AVG(rating), COUNT(rating), COUNT(*)
FROM renting
GROUP BY customer_id;

-- Select only customers with more than 7 movie rentals
SELECT customer_id, AVG(rating), COUNT(rating), COUNT(*)
FROM renting
GROUP BY customer_id
HAVING COUNT(*) > 7;

-- Order by the average rating in ascending order
SELECT customer_id, AVG(rating), COUNT(rating), COUNT(*)
FROM renting
GROUP BY customer_id
HAVING COUNT(*) > 7
ORDER BY AVG(rating) ASC;

-- Join renting with customers
SELECT *
FROM renting r
LEFT JOIN customers c
ON r.customer_id = c.customer_id;

-- Select only records from customers coming from Belgium
SELECT *
FROM renting AS r
LEFT JOIN customers AS c
ON r.customer_id = c.customer_id
WHERE c.country = 'Belgium';

-- Average ratings of customers from Belgium
SELECT AVG(r.rating)
FROM renting AS r
LEFT JOIN customers AS c
ON r.customer_id = c.customer_id
WHERE c.country='Belgium';

-- Choose the correct join statment
SELECT *
FROM renting AS r
LEFT JOIN movies AS m
ON r.movie_id = m.movie_id;

-- Get the revenue from movie rentals, number of rentals, and number of customers
SELECT
    SUM(m.renting_price),
    COUNT(*),
    COUNT(DISTINCT customer_id)
FROM renting AS r
LEFT JOIN movies AS m
ON r.movie_id = m.movie_id;

-- Only look at movie rentals in 2018
SELECT SUM(m.renting_price), COUNT(*), COUNT(DISTINCT r.customer_id)
FROM renting AS r
LEFT JOIN movies AS m
ON r.movie_id = m.movie_id
WHERE date_renting >= '2018-01-01' AND date_renting <= '2018-12-31';

-- Create a list of movie titles and actor names
SELECT a.name, m.title
FROM actsin AS ai
LEFT JOIN movies AS m
ON m.movie_id = ai.movie_id
LEFT JOIN actors AS a
ON a.actor_id = ai.actor_id;

-- Use a join to get the movie title and price for each movie rental
SELECT m.title, m.renting_price
FROM renting AS r
LEFT JOIN movies AS m
ON r.movie_id = m.movie_id;

-- Report the income from movie rentals for each movie
-- Order the result by decreasing income
SELECT rm.title, SUM(rm.renting_price) AS income_movie
FROM
    (SELECT m.title, m.renting_price
     FROM renting AS r
     LEFT JOIN movies AS m
     ON r.movie_id=m.movie_id) AS rm
GROUP BY rm.title
ORDER BY income_movie DESC;

-- Report for male and female actors from the USA
-- The year of birth of the oldest actor
-- The year of birth of the youngest actor
SELECT gender, MAX(a.year_of_birth), MIN(a.year_of_birth)
FROM
    (SELECT *
     FROM actors
     WHERE nationality = 'USA') AS a
GROUP BY gender;

-- Add customer and movie information
SELECT *
FROM renting AS r
LEFT JOIN customers AS c
ON r.customer_id = c.customer_id
LEFT JOIN movies AS m
ON r.movie_id = m.movie_id;

-- Select customers born in the 70s
SELECT *
FROM renting AS r
LEFT JOIN customers AS c ON r.customer_id = c.customer_id
LEFT JOIN movies AS m ON r.movie_id = m.movie_id
WHERE c.date_of_birth BETWEEN '1970-01-01' AND '1979-12-31';

-- Report number of views per movie and  average rating per movie
SELECT m.title, COUNT(*), AVG(r.rating)
FROM renting AS r
LEFT JOIN customers AS c ON c.customer_id = r.customer_id
LEFT JOIN movies AS m ON m.movie_id = r.movie_id
WHERE c.date_of_birth BETWEEN '1970-01-01' AND '1979-12-31'
GROUP BY m.title;

-- Remove movies with only one rental
-- Order with highest rating first
SELECT m.title, COUNT(*),AVG(r.rating)
FROM renting AS r
LEFT JOIN customers AS c ON c.customer_id = r.customer_id
LEFT JOIN movies AS m ON m.movie_id = r.movie_id
WHERE c.date_of_birth BETWEEN '1970-01-01' AND '1979-12-31'
GROUP BY m.title
HAVING COUNT(*) <> 1
ORDER BY AVG(r.rating) DESC;

-- Augment table renting with information about customers
-- Augment the table renting with the table actsin
-- Augment table renting with information about actors
SELECT *
FROM renting AS r
LEFT JOIN customers AS c ON r.customer_id = c.customer_id
LEFT JOIN actsin AS ai ON r.movie_id = ai.movie_id
LEFT JOIN actors AS a ON ai.actor_id = a.actor_id;

-- For each actor, separately for male and female customers
-- Report only actors with more than 5 movie rentals
SELECT a.name,  c.gender,
       COUNT(*) AS number_views,
       AVG(r.rating) AS avg_rating
FROM renting as r
LEFT JOIN customers AS c ON r.customer_id = c.customer_id
LEFT JOIN actsin as ai ON r.movie_id = ai.movie_id
LEFT JOIN actors as a ON ai.actor_id = a.actor_id
GROUP BY a.name, c.gender
HAVING AVG(r.rating) IS NOT NULL AND COUNT(*) > 5
ORDER BY avg_rating DESC, number_views DESC;

-- Select only customers from Spain
SELECT a.name,  c.gender,
       COUNT(*) AS number_views,
       AVG(r.rating) AS avg_rating
FROM renting as r
LEFT JOIN customers AS c ON r.customer_id = c.customer_id
LEFT JOIN actsin as ai ON r.movie_id = ai.movie_id
LEFT JOIN actors as a ON ai.actor_id = a.actor_id
WHERE country = 'Spain'
GROUP BY a.name, c.gender
HAVING AVG(r.rating) IS NOT NULL AND COUNT(*) > 5
ORDER BY avg_rating DESC, number_views DESC;

-- Augment the table renting with information about customers and movies
-- Select only records about rentals since the beginning of 2019
SELECT *
FROM renting AS r
LEFT JOIN customers AS c
ON r.customer_id = c.customer_id
LEFT JOIN movies AS m
ON r.movie_id = m.movie_id
WHERE r. date_renting >= '2019-01-01' ;

SELECT
    c.country,
    COUNT(*) AS number_renting,
    AVG(r.rating) AS average_rating,
    SUM(m.renting_price) AS revenue
FROM renting AS r
LEFT JOIN customers AS c ON r.customer_id = c.customer_id
LEFT JOIN movies AS m ON r.movie_id = m.movie_id
WHERE r. date_renting >= '2019-01-01'
GROUP BY c.country;