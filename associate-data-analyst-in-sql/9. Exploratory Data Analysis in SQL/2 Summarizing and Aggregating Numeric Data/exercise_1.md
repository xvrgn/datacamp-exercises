## Division

Compute the average revenue per employee for Fortune 500 companies by sector.

#### Instructions and Solutions

##### ✅ Instruction 1/1
**Task 1:** Compute revenue per employee by dividing `revenues` by `employees`; casting is used here to produce a numeric result.
```sql
revenues/employees::numeric
```

**Task 2:** Take the average of revenue per employee with `avg()`; alias this as `avg_rev_employee`.
```SQL
-- Select average revenue per employee by sector
SELECT sector, AVG(revenues/employees::numeric) AS avg_rev_employee
FROM fortune500
```

**Task 3:** Group by `sector`.
```SQL
 GROUP BY sector
```

**Task 4:** Order by the average revenue per employee
```SQL
 -- Use the column alias to order the results
 ORDER BY avg_rev_employee;
```

**Final Query**
```sql
SELECT
	sector, 
	AVG(revenues/employees::numeric) AS avg_rev_employee
FROM fortune500
GROUP BY sector
ORDER BY avg_rev_employee;
```