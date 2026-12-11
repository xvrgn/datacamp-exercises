-- Select average revenue per employee by sector
-- Use the column alias to order the results
SELECT
    sector,
    AVG(revenues/employees::numeric) AS avg_rev_employee
FROM fortune500
GROUP BY sector
ORDER BY avg_rev_employee;

-- Divide unanswered_count by question_count
-- Select rows where question_count is not 0
SELECT
    unanswered_count/question_count::numeric AS computed_pct,
    unanswered_pct
FROM stackoverflow
WHERE question_count != 0
LIMIT 10;

-- Select min, avg, max, and stddev of fortune500 profits
SELECT MIN(profits),
       AVG(profits),
       MAX(profits),
       STDDEV(profits)
FROM fortune500;


-- Select sector and summary measures of fortune500 profits
-- What to group by?
-- Order by the average profits
SELECT sector,
       MIN(profits),
       AVG(profits),
       MAX(profits),
       STDDEV(profits)
FROM fortune500
GROUP BY sector
ORDER BY AVG(profits);

-- Compute standard deviation of maximum values
-- Subquery to compute max of question_count by tag
SELECT STDDEV(maxval),
       MIN(maxval),
       MAX(maxval),
       AVG(maxval)
FROM (SELECT tag, MAX(question_count) AS maxval
      FROM stackoverflow
      GROUP BY tag) AS max_results;


-- Truncate employees
-- Count number of companies with each truncated value
SELECT
    TRUNC(employees, -5) AS employee_bin,
    COUNT(*)
FROM fortune500
GROUP BY employee_bin
ORDER BY employee_bin;

-- Truncate employees
-- Count number of companies with each truncated value
SELECT
    TRUNC(employees, -4) AS employee_bin,
    COUNT(*)
FROM fortune500
WHERE employees < 100000
GROUP BY employee_bin
ORDER BY employee_bin;

-- Select the min and max of question_count
SELECT
    MIN(question_count),
    MAX(question_count)
FROM stackoverflow
WHERE tag = 'dropbox';

-- Create lower and upper bounds of bins
SELECT generate_series(2200, 3050, 50) AS lower,
       generate_series(2250, 3100, 50) AS upper;

-- Bins created in Step 2
-- Subset stackoverflow to just tag dropbox (Step 1)
-- Select columns for result
-- What column are you counting to summarize?
-- Join to dropbox (created above), keeping all rows from the bins table in the join
-- Compare question_count to lower and upper
WITH bins AS (
    SELECT generate_series(2200, 3050, 50) AS lower,
           generate_series(2250, 3100, 50) AS upper),
dropbox AS (
    SELECT question_count
    FROM stackoverflow
    WHERE tag='dropbox')
SELECT lower, upper, count(question_count)
FROM bins
LEFT JOIN dropbox
ON question_count >= lower AND question_count < upper
GROUP BY lower, upper
ORDER BY lower;

-- Correlation between revenues and profit
-- Correlation between revenues and assets
-- Correlation between revenues and equity
SELECT
    CORR(revenues, profits) AS rev_profits,
    CORR(revenues, assets) AS rev_assets,
    CORR(revenues, equity) AS rev_equity
FROM fortune500;

-- What groups are you computing statistics by?
-- Select the mean of assets with the avg function
-- Select the median
-- Computing statistics for each what?
-- Order results by a value of interest
SELECT
    sector,
    AVG(assets) AS mean,
    PERCENTILE_DISC(0.5) WITHIN GROUP (ORDER BY assets) AS median
FROM fortune500
GROUP BY sector
ORDER BY median;


-- To clear table if it already exists; fill in name of temp table
DROP TABLE IF EXISTS profit80;

-- Create the temporary table
-- Select the two columns you need; alias as needed
CREATE TEMP TABLE profit80 AS
SELECT sector,
       PERCENTILE_DISC(0.80) WITHIN GROUP (ORDER BY profits) AS pct80
FROM fortune500
GROUP BY sector;

-- See what you created: select all columns and rows from the table you created
SELECT *
FROM profit80;



-- Code from previous step
DROP TABLE IF EXISTS profit80;

CREATE TEMP TABLE profit80 AS
SELECT sector,
       percentile_disc(0.8) WITHIN GROUP (ORDER BY profits) AS pct80
FROM fortune500
GROUP BY sector;

-- Select columns, aliasing as needed
-- What tables do you need to join?
SELECT title,
       fortune500.sector,
       profits,
       profits/pct80 AS ratio
FROM fortune500
LEFT JOIN profit80
ON fortune500.sector=profit80.sector
WHERE profits > pct80;


-- To clear table if it already exists
DROP TABLE IF EXISTS startdates;

-- Create temp table syntax
CREATE TEMP TABLE startdates AS
SELECT
	tag,
	min(date) AS mindate
FROM stackoverflow
GROUP BY tag;

 -- Look at the table you created
SELECT *
FROM startdates;


-- To clear table if it already exists
DROP TABLE IF EXISTS startdates;

CREATE TEMP TABLE startdates AS
SELECT tag, min(date) AS mindate
FROM stackoverflow
GROUP BY tag;

-- Select tag (Remember the table name!) and mindate
-- Select question count on the min and max days
-- Compute the change in question_count (max- min)
-- Join startdates to stackoverflow with alias so_min
-- Join to stackoverflow again with alias so_max
SELECT startdates.tag,
       mindate,
       so_min.question_count AS min_date_question_count,
       so_max.question_count AS max_date_question_count,
       so_max.question_count - so_min.question_count AS change
FROM startdates
INNER JOIN stackoverflow AS so_min
    ON startdates.tag = so_min.tag
    AND startdates.mindate = so_min.date
INNER JOIN stackoverflow AS so_max
    ON startdates.tag = so_max.tag
    AND so_max.date = '2018-09-25';

-- Create temp table
-- Select each correlation
-- Compute correlations
DROP TABLE IF EXISTS correlations;
CREATE TEMP TABLE correlations AS
SELECT 'profits'::varchar AS measure,
       CORR(profits, profits) AS profits,
       CORR(profits, profits_change) AS profits_change,
       CORR(profits, revenues_change) AS revenues_change
FROM fortune500;


DROP TABLE IF EXISTS correlations;

CREATE TEMP TABLE correlations AS
SELECT 'profits'::varchar AS measure,
       corr(profits, profits) AS profits,
       corr(profits, profits_change) AS profits_change,
       corr(profits, revenues_change) AS revenues_change
FROM fortune500;

-- Add a row for profits_change
-- Insert into what table?
INSERT INTO correlations
-- Follow the pattern of the select statement above using profits_change instead of profits
SELECT 'profits_change'::varchar AS measure,
       corr(profits_change, profits) AS profits,
       corr(profits_change, profits_change) AS profits_change,
       corr(profits_change, revenues_change) AS revenues_change
FROM fortune500;

-- Repeat the above, but for revenues_change
INSERT INTO correlations
SELECT 'revenues_change'::varchar AS measure,
       corr(revenues_change, profits) AS profits,
       corr(revenues_change, profits_change) AS profits_change,
       corr(revenues_change, revenues_change) AS revenues_change
FROM fortune500;

-- Select each column, rounding the correlations
SELECT measure,
       ROUND(profits::numeric, 2) AS profits,
       ROUND(profits_change::numeric, 2) AS profits_change,
       ROUND(revenues_change::numeric, 2) AS revenues_change
FROM correlations;