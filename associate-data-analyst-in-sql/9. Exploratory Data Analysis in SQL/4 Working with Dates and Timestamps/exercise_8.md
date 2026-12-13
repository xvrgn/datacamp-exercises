## Find missing dates

The `generate_series()` function can be useful for identifying missing dates.

Recall:

```
generate_series(from, to, interval)
```

where `from` and `to` are dates or timestamps, and `interval` can be specified as a string with a number and a unit of time, such as `'1 month'`.

Are there any days in the Evanston 311 data where no requests were created?

#### Instructions and Solutions

##### ✅ Instruction 1/1
**Task 1:** Write a subquery using `generate_series()` to get all dates between the `min()` and `max()` `date_created` in `evanston311`.
```sql
-- 1) Subquery to generate all dates from min to max date_created
SELECT generate_series(MIN(date_created),
					   MAX(date_created),
					   '1 days'::interval
```

**Task 2:** Write another subquery to select all values of `date_created` as dates from `evanston311`.
```sql
-- 2) Subquery to select all date_created values as dates
SELECT date_created::date
FROM evanston311
```

**Task 3:** Both subqueries should produce values of type `date` (look for the `::`).
```sql
(SELECT generate_series(MIN(date_created),
					   MAX(date_created),
					   '1 days'::interval)::date

(SELECT date_created::date
FROM evanston311)
```

**Task 4:** Select dates (`day`) from the first subquery that are `NOT IN` the results of the second subquery. This gives you days that are not in `date_created`.
```sql
-- 4) Select dates (day from above) that are NOT IN the subquery
 WHERE day NOT IN  
		(SELECT date_created::date
		FROM evanston311);
```

**Final Query**
```sql
SELECT day  
FROM (SELECT generate_series(MIN(date_created),  
                             MAX(date_created),  
                             '1 days'::interval)::date AS day  
      FROM evanston311) AS all_dates  
WHERE day NOT IN (SELECT date_created::date FROM evanston311);
```
