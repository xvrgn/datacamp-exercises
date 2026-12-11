## Summarize group statistics

Sometimes you want to understand how a value varies across groups. For example, how does the maximum value per group vary across groups?

To find out, first summarize by group, and then compute summary statistics of the group results. One way to do this is to compute group values in a subquery, and then summarize the results of the subquery.

For this exercise, what is the standard deviation across tags in the maximum number of Stack Overflow questions per day? What about the mean, min, and max of the maximums as well?

#### Instructions and Solutions

##### ✅ Instruction 1/1
**Task:** Start by writing a subquery to compute the `max()` of `question_count` per tag; alias the subquery result as `maxval`.
```sql
-- Subquery to compute max of question_count by tag
FROM (
	SELECT tag, MAX(question_count) AS maxval
	FROM stackoverflow
	GROUP BY tag) AS max_results; -- alias for subquery
```

**Task 2:** Then compute the standard deviation of `maxval` with `stddev()`.
```sql
STDDEV(maxval)
```

**Task 3:** Compute the `min()`, `max()`, and `avg()` of `maxval` too.
```sql
MIN(maxval),
MAX(maxval),
AVG(maxval)
```

**Final Query**
```sql
-- Compute standard deviation of maximum values  
-- Subquery to compute max of question_count by tag  
SELECT STDDEV(maxval),  
       MIN(maxval),  
       MAX(maxval),  
       AVG(maxval)  
FROM (SELECT tag, MAX(question_count) AS maxval  
      FROM stackoverflow  
      GROUP BY tag) AS max_results;
```
