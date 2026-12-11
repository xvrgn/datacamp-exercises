## Generate series

Summarize the distribution of the number of questions with the tag "dropbox" on Stack Overflow per day by binning the data.

Recall:

```
generate_series(from, to, step)
```

You can reference the slides using the PDF icon in the upper right corner of the screen.

#### Instructions and Solutions

##### ✅ Instruction 1/3
**Task:** Start by selecting the minimum and maximum of the `question_count` column for the tag 'dropbox' so you know the range of values to cover with the bins.
```sql
-- Select the min and max of question_count
SELECT 
	MIN(question_count), 
	MAX(question_count)
FROM stackoverflow
WHERE tag = 'dropbox';
```

##### ✅ Instruction 2/3
**Task:** Next, use `generate_series()` to create bins of size 50 from 2200 to 3100.
- To do this, you need an upper and lower bound to define a bin.
- This will require you to modify the stopping value of the lower bound and the starting value of the upper bound by the bin width.
```sql
-- Create lower and upper bounds of bins
SELECT generate_series(2200, 3050, 50) AS lower,
       generate_series(2250, 3100, 50) AS upper;
```
##### ✅ Instruction 3/3
**Task:** Select `lower` and `upper` from `bins`, along with the count of values within each bin bounds.
- To do this, you'll need to join 'dropbox', which contains the `question_count` for tag "dropbox", to the `bins` created by `generate_series()`.
- The join should occur where the count is greater than or equal to the lower bound, and strictly less than the upper bound.
```sql
-- Bins created in Step 2
WITH bins AS (

      SELECT generate_series(2200, 3050, 50) AS lower,
             generate_series(2250, 3100, 50) AS upper),
-- Subset stackoverflow to just tag dropbox (Step 1)
dropbox AS (
	SELECT question_count 
	FROM stackoverflow
	WHERE tag='dropbox') 
-- Select columns for result
SELECT lower, upper, count(question_count) 
FROM bins  -- Created above
LEFT JOIN dropbox
ON question_count >= lower AND question_count < upper
GROUP BY lower, upper
ORDER BY lower;
```