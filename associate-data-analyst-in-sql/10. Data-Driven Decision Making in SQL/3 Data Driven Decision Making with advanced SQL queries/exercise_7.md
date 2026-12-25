## Customers with at least one rating

Having active customers is a key performance indicator for MovieNow. Make a list of customers who gave at least one rating.

#### Instructions and Solutions

##### ✅ Instruction 1/4
**Task:** Select all records of movie rentals from customer with ID 115.
```sql
-- Select all records of movie rentals from customer with ID 115
SELECT *
FROM renting AS r
WHERE customer_id = 11.5
```

##### ✅ Instruction 2/4
**Task:** Select all records of movie rentals from the customer with ID 115 and exclude records with null ratings.
```sql
-- Exclude those with null ratings
SELECT *
FROM renting
WHERE rating IS NOT NULL
AND customer_id = 115;
```

##### ✅ Instruction 3/4
**Task:** Select all records of movie rentals from the customer with ID 1, excluding null ratings.
```sql
-- Exclude null ratings and select all ratings from customer with ID 1
SELECT *
FROM renting
WHERE rating IS NOT NULL 
AND customer_id = 1;
```

##### ✅ Instruction 4/4
**Task:** Select all customers with at least one rating. Use the first letter of the table as an alias.
```sql
-- Select all customers with at least one rating
SELECT *
FROM customers AS c 
WHERE EXISTS
	(SELECT *
	FROM renting AS r
	WHERE rating IS NOT NULL 
	AND r.customer_id = c.customer_id);
```
