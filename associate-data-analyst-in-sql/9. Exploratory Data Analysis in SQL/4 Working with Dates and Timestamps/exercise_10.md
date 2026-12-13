## Monthly average with missing dates

Find the average number of Evanston 311 requests created per day for each month of the data.

This time, do not ignore dates with no requests.

#### Instructions and Solutions

##### ✅ Instruction 1/1
**Task 1:** Generate a series of dates from 2016-01-01 to 2018-06-30.
```sql
SELECT GENERATE_SERIES('2016-01-01',
						'2018-06-30',
						'1 days'::interval)
```

**Task 2:** Join the series to a subquery to count the number of requests created per day.
```sql
FROM all_days
LEFT JOIN daily_count
ON all_days.date=daily_count.day::date
```

**Task 3:**  Use `date_trunc()` to get months from `date`, which has all dates, NOT `day`.
```sql
DATE_TRUNC('month', date) AS month
```

**Task 4:** Use `coalesce()` to replace NULL `count` values with 0. Compute the average of this value.
```sql
coalesce(count, 0)
```


**Final Query**
```sql
WITH all_days AS (SELECT generate_series('2016-01-01',  
										 '2018-06-30',
										 '1 days'::Interval) AS date),   
daily_count AS (SELECT date_trunc('day', date_created) AS day, count(*) AS count  
                FROM evanston311  
                GROUP BY day)   
SELECT DATE_TRUNC('month', date) AS month,  
       avg(coalesce(count, 0)) AS average  
FROM all_days  
LEFT JOIN daily_count  
ON all_days.date=daily_count.day::date  
GROUP BY month  
ORDER BY month;
```