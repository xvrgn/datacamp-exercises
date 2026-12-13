## Date arithmetic

You can subtract dates or timestamps from each other.

You can add time to dates or timestamps using intervals. An interval is specified with a number of units and the name of a datetime field. For example:

- `'3 days'::interval`
- `'6 months'::interval`
- `'1 month 2 years'::interval`
- `'1 hour 30 minutes'::interval`

Practice date arithmetic with the Evanston 311 data and `now()`.

#### Instructions and Solutions

##### ✅ Instruction 1/4
**Task:** Subtract the minimum `date_created` from the maximum `date_created`.
```sql
-- Subtract the min date_created from the max
SELECT MAX(date_created) - MIN(date_created)
FROM evanston311;
```
##### ✅ Instruction 2/4
**Task:** Using `now()`, find out how old the most recent `evanston311` request was created.
```sql
-- How old is the most recent request?  
SELECT NOW() - MAX(date_created)  
FROM evanston311;
```
##### ✅ Instruction 3/4
**Task:** Add 100 days to the current timestamp.
```sql
-- Add 100 days to the current timestamp
SELECT NOW() + '100 days'::interval;
```

 ##### ✅ **Instruction 4/4**
**Task:** Select the current timestamp and the current timestamp plus 5 minutes.
```sql
-- Select the current timestamp, 
-- and the current timestamp + 5 minutes
SELECT NOW() + '5 minutes'::interval;
```