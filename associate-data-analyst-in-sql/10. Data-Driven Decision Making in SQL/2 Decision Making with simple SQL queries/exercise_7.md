## Income from movies

How much income did each movie generate? To answer this question subsequent select statements can be used.

#### Instructions and Solutions

##### ✅ Instruction 1/3
**Task:** Use a join to get the movie title and price for each movie rental.
```sql
-- Use a join to get the movie title and price for each movie rental
SELECT m.title, m.renting_price
FROM renting AS r
LEFT JOIN movies AS m
ON r.movie_id = m.movie_id;
```

##### ✅ Instruction 2/3
**Task:** Report the total income for each movie. Order the result by decreasing income.
```sql
-- Report the income from movie rentals for each movie 
-- Order the result by decreasing income
SELECT rm.title, 
       SUM(rm.renting_price) AS income_movie
FROM
       (SELECT m.title,  
               m.renting_price
       FROM renting AS r
       LEFT JOIN movies AS m
       ON r.movie_id=m.movie_id) AS rm
GROUP BY rm.title
ORDER BY income_movie DESC; 
```

##### ✅ Instruction 3/3
**Task:** Which statement about the movie 'Django Unchained' is NOT correct? 

**Possible answers**
- The income from this movie is 29.59.
- The income from 'Django Unchained' is lower than from 'The Kingdom'.
- The income from 'Django Unchained' is higher than from 'Simone'.
- 'Django Unchained' has the 5th highest income

**Answer:** The income from 'Django Unchained' is higher than from 'Simone'. This statement is NOT correct. 'Django Unchained' and 'Simone' generated the same income.