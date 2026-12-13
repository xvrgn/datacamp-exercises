## Date truncation

Unlike `date_part()` or `EXTRACT()`, `date_trunc()` keeps date/time units larger than the field you specify as part of the date. So instead of just extracting one component of a timestamp, `date_trunc()` returns the specified unit and all larger ones as well.

Recall the syntax:

```
date_trunc('field', timestamp)
```

Using `date_trunc()`, find the average number of Evanston 311 requests created per day for each month of the data. Ignore days with no requests when taking the average.

#### Instructions and Solutions

##### ✅ Instruction 1/1
**Task 1:** Write a subquery to count the number of requests created per day.
```sql
SELECT DATE_TRUNC('day', date_created) AS day, COUNT(*) AS count
FROM evanston311
GROUP BY day
```

**Task 2:** Select the month and average count per month from the `daily_count` subquery.
```sql
-- Aggregate daily counts by month
SELECT date_trunc('month', day) AS month,
       AVG(count)
```

**Final Query**
```sql
SELECT date_trunc('month', day) AS month,
       AVG(count)
FROM (  SELECT DATE_TRUNC('day', date_created) AS day,
				COUNT(*) AS count
		FROM evanston311
        GROUP BY day) AS daily_count
GROUP BY month
ORDER BY month;
```