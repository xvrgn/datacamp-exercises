## Customers who gave low ratings

Identify customers who were not satisfied with movies they watched on MovieNow. Report a list of customers with minimum rating smaller than 4.

#### Instructions and Solutions

##### ✅ Instruction 1/2
**Task:** Calculate the minimum rating of customer with ID 7.
```sql
-- Calculate the minimum rating of customer with ID 7
SELECT MIN(rating)
FROM renting
WHERE customer_id = 7;
```

##### ✅ Instruction 2/2
**Task:** Select all customers with a minimum rating smaller than 4. Use the first letter of the table as an alias.
```sql
-- Select all customers with a minimum rating smaller than 4 
SELECT *
FROM customers AS c
WHERE 4 > 
	(SELECT MIN(rating)
	FROM renting AS r
	WHERE r.customer_id = c.customer_id);
```
