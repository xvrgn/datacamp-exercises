## Identify favorite actors for Spain

You're now going to explore actor popularity in Spain. Use as alias the first letter of the table, except for the table actsin use ai instead.

#### Instructions and Solutions

##### ✅ Instruction 1/3
**Task:** Augment the table renting with information about customers and actors.
```sql
-- Augment table renting with information about customers 
-- Augment the table renting with the table actsin
-- Augment table renting with information about actors
SELECT *
FROM renting AS r
LEFT JOIN customers AS c ON r.customer_id = c.customer_id
LEFT JOIN actsin AS ai ON r.movie_id = ai.movie_id
LEFT JOIN actors AS a ON ai.actor_id = a.actor_id
```

##### ✅ Instruction 2/3
**Task:** Report the number of movie rentals and the average rating for each actor, separately for male and female customers. Report only actors with more than 5 movie rentals.
```sql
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
```

##### ✅ Instruction 3/3
**Task:** Now, report the favorite actors only for customers from Spain.
```sql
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
```
