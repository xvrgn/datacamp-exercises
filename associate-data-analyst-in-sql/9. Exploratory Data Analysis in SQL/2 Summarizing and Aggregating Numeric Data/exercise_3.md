## Summarize numeric columns

Summarize the profit column in the `fortune500` table using the functions you've learned.

You can access the course slides for reference using the PDF icon in the upper right corner of the screen.

#### Instructions and Solutions

##### ✅ Instruction 1/2
**Task:** Compute the `min()`, `avg()`, `max()`, and `stddev()` of `profits`; don't use any aliases here.
```sql
-- Select min, avg, max, and stddev of fortune500 profits
SELECT MIN(profits),
       AVG(profits),
       MAX(profits),
       STDDEV(profits)
FROM fortune500;
```
##### ✅ Instruction 2/2
**Task:** Repeat Step 1, but this time, creating a grouped summary of `profits` by `sector`, ordering the results by the average `profits` for each `sector`; don't use any aliases here.
```sql
-- Select sector and summary measures of fortune500 profits
-- Order by the average profits
SELECT sector,
       MIN(profits),
       AVG(profits),
       MAX(profits),
       STDDEV(profits)
FROM fortune500
GROUP BY sector
ORDER BY AVG(profits);
```