## Coalesce

The `coalesce()` function can be useful for specifying a default or backup value when a column contains `NULL` values.

`coalesce()` checks arguments in order and returns the first non-`NULL` value, if one exists.

- `coalesce(NULL, 1, 2)` = 1
- `coalesce(NULL, NULL)` = `NULL`
- `coalesce(2, 3, NULL)` = 2

In the `fortune500` data, `industry` contains some missing values. Use `coalesce()` to use the value of `sector` as the industry when `industry` is `NULL`. Then find the most common industry.


#### Instructions and Solutions

##### ✅ Instruction 1/1
**Task 1:** Use `coalesce()` to select the first non-`NULL` value from `industry`, `sector`, or `'Unknown'` as a fallback value.
```sql
-- Use coalesce
SELECT COALESCE(industry, sector, 'Unknown') 
FROM fortune500;
```

**Task 2:** Alias the result of the call to `coalesce()` as `industry2`.
```sql
-- Use coalesce
SELECT COALESCE(industry, sector, 'Unknown') AS industry2
FROM fortune500;
```

**Task 3:** Count the number of rows with each `industry2` value.
```SQL
-- Don't forget to count!
COUNT(*)
```

**Task 4:** Find the most common value of `industry2`.
```SQL
-- Order results to see most common first
-- Limit results to get just the one value you want
ORDER BY COUNT(*) DESC
LIMIT 1
```

**Final query**
```sql
SELECT COALESCE(industry, sector, 'Unknown') AS industry2, COUNT(*)
FROM fortune500 
GROUP BY industry2
ORDER BY COUNT(*) DESC
LIMIT 1;
```

