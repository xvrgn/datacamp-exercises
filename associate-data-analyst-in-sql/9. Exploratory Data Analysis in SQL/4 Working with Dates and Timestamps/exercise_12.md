## Rats!

Requests in category "Rodents- Rats" average over 64 days to resolve. Why?

Investigate in 4 steps:

1. Why is the average so high? Check the distribution of completion times. Hint: `date_trunc()` can be used on intervals.
    
2. See how excluding outliers influences average completion times.
    
3. Do requests made in busy months take longer to complete? Check the correlation between the average completion time and requests per month.
    
4. Compare the number of requests created per month to the number completed.
    

**Remember**: the time to resolve, or completion time, is `date_completed - date_created`.

#### Instructions and Solutions

##### ✅ Instruction 1/4
**Task:** Use `date_trunc()` to examine the distribution of rat request completion times by number of days.
```sql
-- Truncate the time to complete requests to the day 
-- Count requests with each truncated time  
SELECT DATE_TRUNC('day', date_completed - date_created) AS completion_time,  
       COUNT(*)  
FROM evanston311  
WHERE category = 'Rodents- Rats'  
GROUP BY completion_time  
ORDER BY COUNT(*);
```

##### ✅ Instruction 2/4
**Task:** Compute average completion time per category excluding the longest 5% of requests (outliers).
```sql
-- Compute average completion time per category  
-- Where completion time is less than the 95th percentile value
-- Compute the 95th percentile of completion time in a subquery 
SELECT category,  
       AVG(date_completed - date_created) AS avg_completion_time  
FROM evanston311    
WHERE date_completed - date_created <   
      (SELECT percentile_disc(0.95) WITHIN GROUP (ORDER BY date_completed - date_created)  
       FROM evanston311)  
GROUP BY category   
ORDER BY avg_completion_time DESC;
```

##### ✅ Instruction 3/4
**Task:** Get `corr()` between avg. completion time and monthly requests. `EXTRACT(epoch FROM interval)` returns seconds in `interval`.
```sql
-- Compute correlation (corr) between avg_completion time and count from the subquery  
-- Convert date_created to its month with date_trunc  
-- Compute average completion time in number of seconds     SELECT CORR(avg_completion, count)  
FROM (SELECT DATE_TRUNC('month', date_created) AS month,        
             AVG(EXTRACT(epoch FROM date_completed - date_created)) AS avg_completion,  
             count(*) AS count  
      FROM evanston311  
      WHERE category='Rodents- Rats'  
      GROUP BY month) AS monthly_avgs;
```

##### ✅ Instruction 4/4
**Task:**  Select the number of requests created and number of requests completed per month
```sql
-- Compute monthly counts of requests created  
WITH created AS (  
    SELECT DATE_TRUNC('month', date_created) AS month,  
           count(*) AS created_count  
    FROM evanston311  
    WHERE category='Rodents- Rats'  
    GROUP BY month),
-- Compute monthly counts of requests completed  
completed AS (  
    SELECT DATE_TRUNC('month', date_completed) AS month,  
           count(*) AS completed_count  
    FROM evanston311  
    WHERE category='Rodents- Rats'  
    GROUP BY month)
-- Join monthly created and completed counts 
SELECT created.month,  
       created_count,  
       completed_count  
FROM created  
INNER JOIN completed  
ON created.month=completed.month  
ORDER BY created.month;
```
