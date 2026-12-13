## Variation by day of week

Does the time required to complete a request vary by the day of the week on which the request was created?

We can get the name of the day of the week by converting a timestamp to character data:

```
to_char(date_created, 'day') 
```

But character names for the days of the week sort in alphabetical, not chronological, order. To get the chronological order of days of the week with an integer value for each day, we can use:

```
EXTRACT(DOW FROM date_created)
```

`DOW` stands for "day of week."

#### Instructions and Solutions

##### ✅ Instruction 1/1
**Task 1:** Select the name of the day of the week the request was created (`date_created`) as `day`.
```sql
-- Select name of the day of the week the request was created 
SELECT TO_CHAR(date_created, 'day') AS day
```

**Task 2:** Select the mean time between the request completion (`date_completed`) and request creation as `duration`.
```sql
-- Select avg time between request creation and completion
AVG(date_completed - date_created) AS duration
```

**Task 3:** Group by `day` (the name of the day of the week) and the integer value for the day of the week (use a function).
```sql
 -- Group by the name of the day of the week and 
 -- integer value of day of week the request was created
 GROUP BY day, EXTRACT(DOW FROM date_created)
```

**Task 4:** Order by the integer value of the day of the week using the same function used in `GROUP BY`.
```sql
 -- Order by integer value of the day of the week 
 -- the request was created
 ORDER BY EXTRACT(DOW FROM date_created);
```


**Final Query**
```sql
SELECT TO_CHAR(date_created, 'day') AS day, 
       AVG(date_completed - date_created) AS duration
FROM evanston311 
GROUP BY day, EXTRACT(DOW FROM date_created)
ORDER BY EXTRACT(DOW FROM date_created);
```