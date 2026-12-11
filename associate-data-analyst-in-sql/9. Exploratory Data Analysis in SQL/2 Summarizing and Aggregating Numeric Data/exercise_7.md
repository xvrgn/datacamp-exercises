## Correlation

What's the relationship between a company's revenue and its other financial attributes? Compute the correlation between revenues and other financial variables with the `corr()` function.

#### Instructions and Solutions

##### ✅ Instruction 1/1
**Task 1:** Compute the correlation between `revenues` and `profits`.
```sql
-- Correlation between revenues and profit
CORR(revenues, profits) AS rev_profits
```

**Task 2:** Compute the correlation between `revenues` and `assets`.
```sql
-- Correlation between revenues and assets
CORR(revenues, assets) AS rev_assets
```


**Task 3:**  Compute the correlation between `revenues` and `equity`.
```sql
-- Correlation between revenues and equity
CORR(revenues, equity) AS rev_equity
```

**Final Query**
```sql
SELECT 
	CORR(revenues, profits) AS rev_profits,
	CORR(revenues, assets) AS rev_assets,
	CORR(revenues, equity) AS rev_equity 
FROM fortune500;
```