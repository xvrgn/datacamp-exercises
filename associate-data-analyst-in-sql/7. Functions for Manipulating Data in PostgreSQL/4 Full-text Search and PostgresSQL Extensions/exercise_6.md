## User-defined functions in Sakila

If you were running a real-life DVD Rental store, there are many questions that you may need to answer repeatedly like whether a film is in stock at a particular store or the outstanding balance for a particular customer. These types of scenarios are where user-defined functions will come in very handy. The Sakila database has several user-defined functions pre-defined. These functions are available out-of-the-box and can be used in your queries like many of the built-in functions we've learned about in this course.

In this exercise, you will build a query step-by-step that can be used to produce a report to determine which film title is currently held by which customer using the `inventory_held_by_customer()` function.

#### Instructions and Solutions

##### ✅ Instruction 1/3
**Task:** Select the `title` and `inventory_id` columns from the `film` and `inventory` tables in the database.
```sql
-- Select the film title and inventory ids
SELECT f.title, i.inventory_id
FROM film AS f 
INNER JOIN inventory AS i ON f.film_id=i.film_id
```
##### ✅ Instruction 2/3
**Task:** `inventory_id` is currently held by a customer and alias the column as `held_by_cust`
```sql
-- Select the film title, rental and inventory ids
    -- Determine whether the inventory is held by a customer
SELECT f.title, i.inventory_id, inventory_held_by_customer(i.inventory_id) AS held_by_cust 
FROM film as f 
INNER JOIN inventory AS i ON f.film_id=i.film_id
```
##### ✅ Instruction 3/3
**Task:** Now filter your query to only return records where the `inventory_held_by_customer()` function returns a non-null value.
```sql
-- Only include results where the held_by_cust is not null
SELECT 
    f.title, 
    i.inventory_id,
    inventory_held_by_customer(i.inventory_id) as held_by_cust
FROM film as f 
INNER JOIN inventory AS i ON f.film_id=i.film_id 
WHERE inventory_held_by_customer(i.inventory_id) IS NOT NULL;
```