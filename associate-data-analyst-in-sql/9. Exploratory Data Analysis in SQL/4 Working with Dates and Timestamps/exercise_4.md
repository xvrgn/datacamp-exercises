## Completion time by category

The `evanston311` data includes a `date_created` timestamp from when each request was created and a `date_completed` timestamp for when it was completed. The difference between these tells us how long a request was open.

Which `category` of Evanston 311 requests takes the longest to complete?

#### Instructions and Solutions

##### ✅ Instruction 1/1
**Task 1:** Compute the average difference between the completion timestamp and the creation timestamp by `category`.
```sql
AVG(date_completed - date_created) AS completion_time
```

**Task 2:** Order the results with the largest average time to complete the request first.
```sql
ORDER BY completion_time DESC;
```

**Final Query**
```sql
-- Select the category and the average completion time by category  
-- Order the results  
SELECT category,  
       AVG(date_completed - date_created) AS completion_time  
FROM evanston311  
GROUP BY category  
ORDER BY completion_time DESC;
```

