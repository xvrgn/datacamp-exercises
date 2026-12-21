## First account for each country

Conduct an analysis to see when the first customer accounts were created for each country

#### Instructions and Solutions

##### ✅ Instruction 1/1
**Task 1:** Create a table with a row for each country and columns for the country name and the date when the first customer account was created.
```sql
-- For each country report the earliest date when an account was created
SELECT country, MIN(date_account_start)
FROM customers
GROUP BY country;
```

**Task 2:** Use the alias first_account for the column with the dates.
```sql
SELECT country, MIN(date_account_start) AS first_account
FROM customers
GROUP BY country;
```

**Task 3:** Order by date in ascending order
```sql
SELECT country, MIN(date_account_start) AS first_account
FROM customers
GROUP BY country
ORDER BY first_account;
```