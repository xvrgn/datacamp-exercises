## Custom aggregation periods

Find the median number of Evanston 311 requests per day in each six month period from 2016-01-01 to 2018-06-30. Build the query following the three steps below.

Recall that to aggregate data by non-standard date/time intervals, such as six months, you can use `generate_series()` to create bins with lower and upper bounds of time, and then summarize observations that fall in each bin.

Remember: you can access the slides with an example of this type of query using the PDF icon link in the upper right corner of the screen.

#### Instructions and Solutions

##### ✅ Instruction 1/3
**Task:** Use `generate_series()` to create bins of 6 month intervals. Recall that the **upper bin values are exclusive**, so the values need to be one day greater than the last day to be included in the bin.
- Notice how in the sample code, the **first** bin value of the upper bound is July 1st, and **_not_** June 30th.
- Use the same approach when creating the **last** bin values of the lower and upper bounds (i.e. for 2018).
```sql
-- Generate 6 month bins covering 2016-01-01 to 2018-06-30
-- Create lower bounds of bins
SELECT generate_series('2016-01-01',
                       '2018-01-01',
                       '6 months'::interval) AS lower,
-- Create upper bounds of bins
       generate_series('2016-07-01',
                       '2018-07-01',
                       '6 months'::interval) AS upper;
```

##### ✅ Instruction 2/3
**Task:** Count the number of requests _created_ per day. Remember to _not_ count `*`, or you will risk counting `NULL` values.
- Include days with no requests by joining `evanston311` to a **daily** series from 2016-01-01 to 2018-06-30.
- Note that because we are not generating bins, you can use June 30th as your series end date._
```sql
-- Count number of requests made per day
-- Use a daily series from 2016-01-01 to 2018-06-30 to include days with no requests
-- match day from above (which is a date) to date_created
SELECT day, COUNT(date_created) AS count
FROM (SELECT generate_series('2016-01-01',  -- series start date
                               '2018-06-30',  -- series end date
                               '1 days'::interval)::date AS day) AS daily_series
LEFT JOIN evanston311
ON day = date_created::date
GROUP BY day;
```

##### ✅ Instruction 3/3
**Task:** Assign each daily count to a single 6 month bin by joining `bins` to `daily_counts`. Compute the median value per bin using `percentile_disc()`.
```sql
-- Bins from Step 1
WITH bins AS (
      SELECT generate_series('2016-01-01',
                            '2018-01-01',
                            '6 months'::interval) AS lower,
            generate_series('2016-07-01',
                            '2018-07-01',
                            '6 months'::interval) AS upper),
-- Daily counts from Step 2
daily_counts AS (
	SELECT day, count(date_created) AS count
	FROM (SELECT generate_series('2016-01-01',
								 '2018-06-30',
								 '1 day'::interval)::date AS day) AS daily_series
	LEFT JOIN evanston311
	ON day = date_created::date
	GROUP BY day)

-- Select bin bounds 
-- Compute median of count for each bin
SELECT lower, upper, percentile_disc(0.5) WITHIN GROUP (ORDER BY count) AS median
FROM bins
LEFT JOIN daily_counts
ON day >= lower AND day < upper
GROUP BY lower, upper
ORDER BY lower;
```