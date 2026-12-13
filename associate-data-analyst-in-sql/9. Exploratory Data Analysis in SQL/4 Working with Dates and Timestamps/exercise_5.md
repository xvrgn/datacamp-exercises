## Date parts

The `date_part()` function is useful when you want to aggregate data by a unit of time across multiple larger units of time. For example, aggregating data by month across different years, or aggregating by hour across different days.

Recall that you use `date_part()` as:

```
SELECT date_part('field', timestamp);
```

In this exercise, you'll use `date_part()` to gain insights about when Evanston 311 requests are submitted and completed.

#### Instructions and Solutions

##### ✅ Instruction 1/3
**Task:** How many requests are created in each of the 24 months during 2016-2017?
```SQL
-- Extract the month from date_created and count requests  
-- Limit the date range  
-- Group by what to get monthly counts?  
SELECT EXTRACT(MONTH FROM date_created) AS month,  
       COUNT(*)  
FROM evanston311  
WHERE EXTRACT(YEAR FROM date_created) >= 2016  
  AND EXTRACT(YEAR FROM date_created) <= 2017  
GROUP BY month;
```

##### ✅ Instruction 2/3
**Task:** What is the most common hour of the day for requests to be created?
```SQL
-- Get the hour and count requests  
-- Order results to select most common  
SELECT DATE_PART('hour', date_created) AS hour,  
       count(*)  
FROM evanston311  
GROUP BY hour  
ORDER BY COUNT(*) DESC  
LIMIT 1;
```

##### ✅ Instruction 3/3
**Task:** During what hours are requests usually completed? Count requests completed by hour. Order the results by hour.
```SQL
-- Count requests completed by hour  
SELECT DATE_PART('hour', date_completed) AS hour,  
       COUNT(*)  
FROM evanston311  
GROUP BY hour  
ORDER BY hour DESC;
```