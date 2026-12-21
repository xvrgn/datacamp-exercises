## Join renting and customers

For many analyses it is necessary to add customer information to the data in the table renting

#### Instructions and Solutions

##### ✅ Instruction 1/3
**Task:** Augment the table `renting` with all columns from the table `customers` with a LEFT JOIN.
Use as alias' for the tables `r` and `c` respectively.
```sql
-- Join renting with customers
SELECT *
FROM renting r
LEFT JOIN customers c
ON r.customer_id = c.customer_id;
```

##### ✅ Instruction 2/3
**Task:** Select only records from customers coming from Belgium.
```sql
-- Select only records from customers coming from Belgium
SELECT *
FROM renting AS r
LEFT JOIN customers AS c
ON r.customer_id = c.customer_id
WHERE c.country = 'Belgium';
```

##### ✅ Instruction 3/3
**Task:** Average ratings of customers from Belgium.
```sql
-- Average ratings of customers from Belgium
SELECT AVG(r.rating)
FROM renting AS r
LEFT JOIN customers AS c
ON r.customer_id = c.customer_id
WHERE c.country='Belgium';
```