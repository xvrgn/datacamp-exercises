## Mean and Median

Compute the mean (`avg()`) and median assets of Fortune 500 companies by sector.

Use the `percentile_disc()` function to compute the median:

```
percentile_disc(0.5) 
WITHIN GROUP (ORDER BY column_name)
```

#### Instructions and Solutions

##### ✅ Instruction 1/1
**Task 1:** Select the mean and median of `assets`.
```sql
-- Select the mean of assets with the avg function
AVG(assets) AS mean
-- Select the median
PERCENTILE_DISC(0.5) WITHIN GROUP (ORDER BY assets) AS median
```

**Task 2:** Group by `sector`.
```sql
 -- Computing statistics for each sector
GROUP BY sector
```

**Task 3:** Order the results by the mean.
```sql
 -- Order results by a value of interest
 ORDER BY median;
```


**Final Query**
```sql
SELECT 
	sector,
	AVG(assets) AS mean,
	PERCENTILE_DISC(0.5) WITHIN GROUP (ORDER BY assets) AS median
FROM fortune500
GROUP BY sector
ORDER BY median;
```