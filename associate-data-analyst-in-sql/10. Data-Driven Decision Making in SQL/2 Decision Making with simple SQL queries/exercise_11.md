## KPIs per country

In chapter 1 you were asked to provide a report about the development of the company. This time you have to prepare a similar report with KPIs for each country separately. Your manager is interested in the total number of movie rentals, the average rating of all movies and the total revenue for each country since the beginning of 2019.

#### Instructions and Solutions

##### ✅ Instruction 1/2
**Task:** Augment the table renting with information about customers and movies. Use as alias the first latter of the table name. Select only records about rentals since beginning of 2019.
```sql
-- Augment the table renting with information about customers and movies
-- Select only records about rentals since the beginning of 2019
SELECT *
FROM renting AS r
LEFT JOIN customers AS c
    ON r.customer_id = c.customer_id
LEFT JOIN movies AS m
    ON r.movie_id = m.movie_id
WHERE r. date_renting >= '2019-01-01' ;
```

##### ✅ Instruction 2/2
**Task:** Calculate the number of movie rentals, average rating, and revenue from movie rentals. Report these KPIs for each country.
```sql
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
```