## Longest gap

What is the longest time between Evanston 311 requests being submitted?

Recall the syntax for `lead()` and `lag()`:

```
lag(column_to_adjust) OVER (ORDER BY ordering_column)
lead(column_to_adjust) OVER (ORDER BY ordering_column)
```

#### Instructions and Solutions

##### ✅ Instruction 1/1
**Task 1:** Select `date_created` and the `date_created` of the previous request using `lead()` or `lag()` as appropriate.
```sql
SELECT date_created, lag(date_created) OVER (ORDER BY date_created) AS previous,
```

**Task 2:** Compute the gap between each request and the previous request.
```sql
date_created - LAG(date_created) OVER (ORDER BY date_created) AS gap
```

**Task 3:** Select the row with the maximum gap.
```sql
SELECT MAX(gap)
FROM request_gaps
```

**Final Query**
```sql
WITH request_gaps AS (
        SELECT date_created,
               lag(date_created) OVER (ORDER BY date_created) AS previous,
               date_created - LAG(date_created) OVER (ORDER BY date_created) AS gap
        FROM evanston311)
SELECT *
FROM request_gaps
WHERE gap = (
	SELECT MAX(gap)
	FROM request_gaps);
```