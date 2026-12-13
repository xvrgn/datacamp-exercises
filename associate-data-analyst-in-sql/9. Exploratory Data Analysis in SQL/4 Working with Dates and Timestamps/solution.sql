-- Count requests created on January 31, 2017
SELECT count(*)
FROM evanston311
WHERE date_created::date = '2017-01-31';

-- Count requests created on February 29, 2016
SELECT count(*)
FROM evanston311
WHERE date_created >= '2016-02-29'
  AND date_created < '2016-03-01' ;

-- Count requests created on March 13, 2017
SELECT count(*)
FROM evanston311
WHERE date_created >= '2017-03-13'
  AND date_created < '2017-03-13'::date + 1;

-- Subtract the min date_created from the max
SELECT MAX(date_created) - MIN(date_created)
FROM evanston311;

-- How old is the most recent request?
SELECT NOW() - MAX(date_created)
FROM evanston311;

-- Add 100 days to the current timestamp
SELECT NOW() + '100 days'::interval;

-- Select the current timestamp,
-- and the current timestamp + 5 minutes
SELECT NOW() + '5 minutes'::interval;

-- Select the category and the average completion time by category
-- Order the results
SELECT category,
       AVG(date_completed - date_created) AS completion_time
FROM evanston311
GROUP BY category
ORDER BY completion_time DESC;

-- Extract the month from date_created and count requests
-- Limit the date range
-- Group by what to get monthly counts?
SELECT EXTRACT(MONTH FROM date_created) AS month,
       COUNT(*)
FROM evanston311
WHERE EXTRACT(YEAR FROM date_created) >= 2016
  AND EXTRACT(YEAR FROM date_created) <= 2017
GROUP BY month;

-- Get the hour and count requests
-- Order results to select most common
SELECT DATE_PART('hour', date_created) AS hour,
       count(*)
FROM evanston311
GROUP BY hour
ORDER BY COUNT(*) DESC
LIMIT 1;

-- Count requests completed by hour
SELECT DATE_PART('hour', date_completed) AS hour,
       COUNT(*)
FROM evanston311
GROUP BY hour
ORDER BY hour DESC;

-- Select name of the day of the week the request was created
-- Select avg time between request creation and completion
-- Group by the name of the day of the week and
-- integer value of day of week the request was created
-- Order by integer value of the day of the week
-- the request was created
SELECT TO_CHAR(date_created, 'day') AS day,
       AVG(date_completed - date_created) AS duration
FROM evanston311
GROUP BY day, EXTRACT(DOW FROM date_created)
ORDER BY EXTRACT(DOW FROM date_created);


-- Aggregate daily counts by month
-- Subquery to compute daily counts
SELECT date_trunc('month', day) AS month,
       AVG(count)
FROM (SELECT DATE_TRUNC('day', date_created) AS day,
             COUNT(*) AS count
      FROM evanston311
      GROUP BY day) AS daily_count
GROUP BY month
ORDER BY month;

-- 1) Subquery to generate all dates from min to max date_created
-- 2) Subquery to select all date_created values as dates
-- 4) Select dates (day from above) that are NOT IN the subquery
SELECT day
FROM (SELECT generate_series(MIN(date_created),
                             MAX(date_created),
                             '1 days'::interval)::date AS day
      FROM evanston311) AS all_dates
WHERE day NOT IN (SELECT date_created::date FROM evanston311);


-- Generate 6 month bins covering 2016-01-01 to 2018-06-30
-- Create lower bounds of bins
-- Create upper bounds of bins
SELECT generate_series('2016-01-01',
                       '2018-01-01',
                       '6 months'::interval) AS lower,
       generate_series('2016-07-01',
                       '2018-07-01',
                       '6 months'::interval) AS upper;

-- Count number of requests made per day
-- Use a daily series from 2016-01-01 to 2018-06-30
-- to include days with no requests
-- match day from above (which is a date) to date_created
SELECT day, COUNT(date_created) AS count
FROM (SELECT generate_series('2016-01-01',  -- series start date
                             '2018-06-30',  -- series end date
                             '1 days'::interval)::date AS day) AS daily_series
LEFT JOIN evanston311
ON day = date_created::date
GROUP BY day;


-- Bins from Step 1
WITH bins AS (
    SELECT generate_series('2016-01-01',
                           '2018-01-01',
                           '6 months'::interval) AS lower,
           generate_series('2016-07-01',
                           '2018-07-01',
                           '6 months'::interval) AS upper),
-- Daily counts from Step 2
daily_counts AS (
    SELECT day, count(date_created) AS count
    FROM (SELECT generate_series('2016-01-01',
                                 '2018-06-30',
                                 '1 day'::interval)::date AS day) AS daily_series
    LEFT JOIN evanston311
    ON day = date_created::date
    GROUP BY day)
-- Select bin bounds
-- Compute median of count for each bin
SELECT lower,
       upper,
       percentile_disc(0.5) WITHIN GROUP (ORDER BY count) AS median
FROM bins
LEFT JOIN daily_counts
ON day >= lower AND day < upper
GROUP BY lower, upper
ORDER BY lower;


-- generate series with all days from 2016-01-01 to 2018-06-30
WITH all_days AS
         (SELECT generate_series('2016-01-01',
                                 '2018-06-30',
                                 '1 days'::Interval) AS date),
     -- Subquery to compute daily counts
daily_count AS (SELECT date_trunc('day', date_created) AS day, count(*) AS count
                FROM evanston311
                GROUP BY day)
-- Aggregate daily counts by month using date_trunc
-- Use coalesce to replace NULL count values with 0
SELECT DATE_TRUNC('month', date) AS month,
       avg(coalesce(count, 0)) AS average
FROM all_days
LEFT JOIN daily_count
ON all_days.date=daily_count.day::date
GROUP BY month
ORDER BY month;

-- Compute the gaps
-- compute gap as date_created minus lead or lag
WITH request_gaps AS (
    SELECT date_created,
           lag(date_created) OVER (ORDER BY date_created) AS previous,
           date_created - LAG(date_created) OVER (ORDER BY date_created) AS gap
    FROM evanston311)
-- Select the row with the maximum gap
-- Subquery to select maximum gap from request_gaps
SELECT *
FROM request_gaps
WHERE gap = (SELECT MAX(gap)
             FROM request_gaps);


-- Truncate the time to complete requests to the day
-- Count requests with each truncated time
SELECT DATE_TRUNC('day', date_completed - date_created) AS completion_time,
       COUNT(*)
FROM evanston311
WHERE category = 'Rodents- Rats'
GROUP BY completion_time
ORDER BY COUNT(*);


SELECT category,
       -- Compute average completion time per category
       AVG(date_completed - date_created) AS avg_completion_time
FROM evanston311
-- Where completion time is less than the 95th percentile value
WHERE date_completed - date_created <
-- Compute the 95th percentile of completion time in a subquery
      (SELECT percentile_disc(0.95) WITHIN GROUP (ORDER BY date_completed - date_created)
       FROM evanston311)
GROUP BY category
-- Order the results
ORDER BY avg_completion_time DESC;


-- Compute correlation (corr) between avg_completion time and count from the subquery
-- Convert date_created to its month with date_trunc
-- Compute average completion time in number of seconds
SELECT CORR(avg_completion, count)
FROM (SELECT DATE_TRUNC('month', date_created) AS month,
             AVG(EXTRACT(epoch FROM date_completed - date_created)) AS avg_completion,
             count(*) AS count
      FROM evanston311
      WHERE category='Rodents- Rats'
      GROUP BY month) AS monthly_avgs;

-- Compute monthly counts of requests created
-- Compute monthly counts of requests completed
-- Join monthly created and completed counts
WITH created AS (
    SELECT DATE_TRUNC('month', date_created) AS month,
           count(*) AS created_count
    FROM evanston311
    WHERE category='Rodents- Rats'
    GROUP BY month),
completed AS (
    SELECT DATE_TRUNC('month', date_completed) AS month,
           count(*) AS completed_count
    FROM evanston311
    WHERE category='Rodents- Rats'
    GROUP BY month)
SELECT created.month,
       created_count,
       completed_count
FROM created
INNER JOIN completed
ON created.month=completed.month
ORDER BY created.month;