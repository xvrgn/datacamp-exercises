## Exploring the database

Explore the tables and its columns. Which of the following quantities can't be computed?

#### Instructions and Solutions

##### ✅ Instruction 1/1
**Possible answers**
1. The number of customers from each country
2. The number of movies with an international award
3. The average rating of a movie
4. The number  of movies with the actor Daniel Radcliffe

**Answer:** The number of movies with an international award. There is no information about movie awards in the data

**Solution**
```sql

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
FROM movies.actors
LEFT JOIN actsin
USING(actor_id)
GROUP BY name
HAVING name = 'Daniel Radcliffe';
```