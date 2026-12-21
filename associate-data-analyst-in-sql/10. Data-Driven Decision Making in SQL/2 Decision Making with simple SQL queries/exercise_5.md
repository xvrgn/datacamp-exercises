## Aggregating revenue, rentals and active customers

The management of MovieNow wants to report key performance indicators (KPIs) for the performance of the company in 2018. They are interested in measuring the financial successes as well as user engagement. Important KPIs are, therefore, the revenue coming from movie rentals, the number of movie rentals and the number of active customers.


#### Instructions and Solutions

##### ✅ Instruction 1/3
**Task:** First, you need to join `movies` on `renting` to include the `renting_price` from the movies table for each renting record. Use as alias' for the tables `m` and `r` respectively.
```sql
-- Choose the correct join statment
SELECT *
FROM renting AS r
LEFT JOIN movies AS m 
ON r.movie_id = m.movie_id;
```

##### ✅ Instruction 2/3
**Task:** Calculate the revenue coming from movie rentals, the number of movie rentals and the number of customers who rented a movie
```sql
-- Get the revenue from movie rentals, number of rentals, and number of customers
SELECT 
	SUM(m.renting_price),
	COUNT(*),
	COUNT(DISTINCT customer_id)
FROM renting AS r
LEFT JOIN movies AS m
ON r.movie_id = m.movie_id;
```

##### ✅ Instruction 3/3
**Task:** Now, you can report these values for the year 2018. Calculate the revenue in 2018, the number of movie rentals and the number of active customers in 2018. An active customer is a customer who rented at least one movie in 2018.
```sql
-- Only look at movie rentals in 2018
SELECT SUM(m.renting_price), COUNT(*), COUNT(DISTINCT r.customer_id)
FROM renting AS r
LEFT JOIN movies AS m
ON r.movie_id = m.movie_id
WHERE date_renting >= '2018-01-01' AND date_renting <= '2018-12-31';
```