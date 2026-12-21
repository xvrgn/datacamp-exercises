## Identify favorite movies for a group of customers

Which is the facorite movie on MovieNow? Answer this question for a specific group of customers: for all customers born in the 70s.

#### Instructions and Solutions

##### ✅ Instruction 1/4
**Task:** Augment the table renting with customer information and information about the movies.
For each join use the first letter of the table name as alias.
```sql
-- Add customer and movie information
SELECT *
FROM renting AS r
LEFT JOIN customers AS c
    ON r.customer_id = c.customer_id
LEFT JOIN movies AS m
    ON r.movie_id = m.movie_id;
```

##### ✅ Instruction 2/4
**Task:** Select only those records of customers born in the 70s.
```sql
-- Select customers born in the 70s
SELECT *
FROM renting AS r
LEFT JOIN customers AS c ON r.customer_id = c.customer_id
LEFT JOIN movies AS m ON r.movie_id = m.movie_id;
WHERE c.date_of_birth BETWEEN '1970-01-01' AND '1979-12-31';
```

##### ✅ Instruction 3/4
**Task:** For each movie, report the number of times it was rented, as well as the average rating. Limit your results to customers born in the 1970s.
```sql
-- Report number of views per movie and  average rating per movie
SELECT m.title, COUNT(*), AVG(r.rating)
FROM renting AS r
LEFT JOIN customers AS c ON c.customer_id = r.customer_id
LEFT JOIN movies AS m ON m.movie_id = r.movie_id
WHERE c.date_of_birth BETWEEN '1970-01-01' AND '1979-12-31'
GROUP BY m.title;
```

##### ✅ Instruction 4/4
**Task:** Remove those movies from the table with only one rental. Order the result table such that movies with highest rating come first.
```sql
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
```
