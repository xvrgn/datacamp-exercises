## Average rating per customer

Similar to what you just did, you will now look at the average movie ratings, this time for customers. So you will obtain a table with the average rating given by each customer. Further, you will include the number of ratings and the number of movie rentals per customer. You will report these summary statistics only for customers with more than 7 movie rentals and order them in ascending order by the average rating.

#### Instructions and Solutions

##### ✅ Instruction 1/1
**Task 1:** Group the data in the table renting by customer_id and report the customer_id, the average rating, the number of ratings and the number of movie rentals.
```sql
-- Report the customer_id, average rating, number of ratings per customer,
-- and number of movie rentals per customer
SELECT customer_id, AVG(rating), COUNT(rating), COUNT(*)
FROM renting
GROUP BY customer_id;
```

**Task 2:** Select only customers with more than 7 movie rentals.
```sql
-- Select only customers with more than 7 movie rentals
SELECT customer_id, AVG(rating), COUNT(rating), COUNT(*)
FROM renting
GROUP BY customer_id
HAVING COUNT(*) > 7
```

**Task 3:** Order the resulting table by the average rating in ascending order.
```sql
-- Order by the average rating in ascending order
SELECT customer_id, AVG(rating), COUNT(rating), COUNT(*)
FROM renting
GROUP BY customer_id
HAVING COUNT(*) > 7
ORDER BY AVG(rating) ASC;
```