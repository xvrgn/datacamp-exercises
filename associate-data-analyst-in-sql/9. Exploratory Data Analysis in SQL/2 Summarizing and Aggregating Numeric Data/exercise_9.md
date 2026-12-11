## Create a temp table

Find the Fortune 500 companies that have profits in the top 20% for their sector (compared to other Fortune 500 companies).

To do this, first, find the 80th percentile of profit for each sector with

```
percentile_disc(fraction) 
WITHIN GROUP (ORDER BY sort_expression)
```

and save the results in a temporary table.

Then join `fortune500` to the temporary table to select companies with profits greater than the 80th percentile cut-off.

#### Instructions and Solutions

##### ✅ Instruction 1/2
**Task:** Create a temporary table called `profit80` containing the `sector` and 80th percentile of `profits` for each `sector`. Alias the percentile column as `pct80`.
```sql
-- To clear table if it already exists; fill in name of temp table  
DROP TABLE IF EXISTS profit80;  
  
-- Create the temporary table  
-- Select the two columns you need; alias as needed  
CREATE TEMP TABLE profit80 AS  
SELECT sector,  
       PERCENTILE_DISC(0.80) WITHIN GROUP (ORDER BY profits) AS pct80  
FROM fortune500  
GROUP BY sector;  
  
-- See what you created: select all columns and rows from the table you created  
SELECT *  
FROM profit80;
```
##### ✅ Instruction 2/2
**Task:** Using the `profit80` table you created in step 1, select companies that have `profits` greater than `pct80`. Select the `title`, `sector`, `profits` from `fortune500`, as well as the `ratio` of the company's profits to the 80th percentile profit.
```sql
-- Select columns, aliasing as needed  
-- What tables do you need to join?  SELECT title,   
       fortune500.sector,  
       profits,   
       profits/pct80 AS ratio  
FROM fortune500  
LEFT JOIN profit80  
ON fortune500.sector=profit80.sector  
WHERE profits > pct80;
```