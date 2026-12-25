## Frequent customers

Report a list of customers who frequently rent movies on MovieNow.

#### Instructions and Solutions

##### ✅ Instruction 1/1
**Task:** - List all customer information for customers who rented more than 10 movies.
```sql
-- Select all customers with more than 10 movie rentals
SELECT *
FROM customers
WHERE customer_id IN
	(SELECT customer_id
	FROM renting
	GROUP BY customer_id
	HAVING COUNT(customer_id) > 10);
```
```