## Insert into a temp table

While you can join the results of multiple similar queries together with `UNION`, sometimes it's easier to break a query down into steps. You can do this by creating a temporary table and inserting rows into it.

Compute the correlations between each pair of `profits`, `profits_change`, and `revenues_change` from the Fortune 500 data.

The resulting temporary table should have the following structure:

|measure|profits|profits_change|revenues_change|
|---|---|---|---|
|profits|1.00|#|#|
|profits_change|#|1.00|#|
|revenues_change|#|#|1.00|

Recall the `round()` function to make the results more readable:

```
round(column_name::numeric, decimal_places)
```

Note that Steps 1 and 2 do not produce output. It is normal for the query result pane to say "Your query did not generate any results."

#### Instructions and Solutions

##### ✅ Instruction 1/3
**Task:** Create a temp table `correlations`.
- Compute the correlation between `profits` and each of the three variables (i.e. correlate `profits` with `profits`, `profits` with `profits_change`, etc).
- Alias columns by the name of the variable for which the correlation with `profits` is being computed.
```sql
DROP TABLE IF EXISTS correlations;

-- Create temp table 
CREATE TEMP TABLE correlations AS

-- Select each correlation
SELECT 'profits'::varchar AS measure,
       CORR(profits, profits) AS profits,
       CORR(profits, profits_change) AS profits_change,
       CORR(profits, revenues_change) AS revenues_change
FROM fortune500;
```

##### ✅ Instruction 2/3
**Task:** Insert rows into the `correlations` table for `profits_change` and `revenues_change`.
```sql
DROP TABLE IF EXISTS correlations;

  
CREATE TEMP TABLE correlations AS
SELECT 'profits'::varchar AS measure,
       corr(profits, profits) AS profits,
       corr(profits, profits_change) AS profits_change,
       corr(profits, revenues_change) AS revenues_change
FROM fortune500;

  

-- Add a row for profits_change
INSERT INTO correlations
-- Follow the pattern of the select statement above using profits_change instead of profits
SELECT 'profits_change'::varchar AS measure,
       corr(profits_change, profits) AS profits,
       corr(profits_change, profits_change) AS profits_change,
       corr(profits_change, revenues_change) AS revenues_change
FROM fortune500;

-- Repeat the above, but for revenues_change
INSERT INTO correlations
SELECT 'revenues_change'::varchar AS measure,
       corr(revenues_change, profits) AS profits,
       corr(revenues_change, profits_change) AS profits_change,
       corr(revenues_change, revenues_change) AS revenues_change
FROM fortune500;
```

##### ✅ Instruction 3/3
**Task:** Select all rows and columns from the `correlations` table to view the correlation matrix.
- First, you will need to round each correlation to 2 decimal places.
- The output of `corr()` is of type `double precision`, so you will need to also cast columns to `numeric`.
```sql
-- Select each column, rounding the correlations
SELECT measure, 
       ROUND(profits::numeric, 2) AS profits,
       ROUND(profits_change::numeric, 2) AS profits_change,
       ROUND(revenues_change::numeric, 2) AS revenues_change
FROM correlations;
```
