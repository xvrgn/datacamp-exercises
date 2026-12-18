## Summarizing customer information

In most business decisions, customers are analyzed in groups, such as customers per country or customers per age group

#### Instructions and Solutions

##### ✅ Instruction 1/3
**Task:** Count the number of customers born in the 80s.
```sql
-- Count the total number of customers born between 1980-01-01 and 1989-12-31
SELECT COUNT(*) 
FROM customers
WHERE date_of_birth BETWEEN '1980-01-01' AND '1989-12-31';
```

##### ✅ Instruction 2/3
**Task:** Count the number of customers from Germany.
```sql
-- Count the total number of customers from Germany
SELECT COUNT(*)
FROM customers
WHERE country = 'Germany';
```

##### ✅ Instruction 3/3
**Task:** Count the number of countries where MovieNow has customers
```sql
-- Count the number of countries
SELECT COUNT(DISTINCT country)
FROM customers;
```