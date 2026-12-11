## Truncate

Use `trunc()` to examine the distributions of attributes of the Fortune 500 companies.

Remember that `trunc()` truncates numbers by replacing lower place value digits with zeros:

```
trunc(value_to_truncate, places_to_truncate)
```

Negative values for `places_to_truncate` indicate digits to the left of the decimal to replace, while positive values indicate digits to the right of the decimal to keep.

#### Instructions and Solutions

##### ✅ Instruction 1/2
**Task:** Use `trunc()` to truncate `employees` to the 100,000s (5 zeros). Count the number of observations with each truncated value.
```sql
-- Truncate employees
-- Count number of companies with each truncated value
SELECT
	TRUNC(employees, -5) AS employee_bin,
	COUNT(*)
FROM fortune500
GROUP BY employee_bin
ORDER BY employee_bin;
```

##### ✅ Instruction 2/2
**Task:** Repeat step 1 for companies with < 100,000 employees (most common). This time, truncate `employees` to the 10,000s place.
```SQL
-- Truncate employees
-- Count number of companies with each truncated value
SELECT 
	TRUNC(employees, -4) AS employee_bin,
	COUNT(*)
FROM fortune500
WHERE employees < 100000
GROUP BY employee_bin
ORDER BY employee_bin;
```