SELECT COUNT(*) FROM fortune500;

SELECT COUNT(*) FROM tag_company;

SELECT COUNT(*) FROM stackoverflow;

SELECT COUNT(*) FROM tag_type;

-- Count the number of null values in the ticker column
SELECT count(*) - COUNT(ticker) AS missing
FROM fortune500;

-- Count the number of null values in the industry column
SELECT COUNT(*) - COUNT(industry) AS missing
FROM fortune500;

-- Table(s) to select from
SELECT company.name
FROM company
INNER JOIN fortune500
ON company.ticker=fortune500.ticker;

-- check constraint tyoe
SELECT column_name, tc.constraint_type
FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE kc
INNER JOIN INFORMATION_SCHEMA.TABLE_CONSTRAINTS tc
USING(constraint_name)
WHERE kc.table_name = 'stackoverflow' AND kc.column_name = 'tag';

-- check if it containts null
SELECT  COUNT(tag)  AS  null_count
FROM  tag_type
WHERE  tag  IS  NULL;

-- check for duplicate values
SELECT tag, COUNT(*) AS duplicates
FROM stackoverflow
GROUP BY tag
HAVING COUNT(*) > 1;

-- check both tables count
SELECT
    COUNT(tag)  AS  tagType_count,
    (SELECT  COUNT(tag)  FROM  stackoverflow)  AS  stackoverflow_count
FROM  tag_type;

-- Count the number of tags with each type
-- To get the count for each type, what do you need to do?
-- Order the results with the most common tag types listed first
SELECT type, COUNT(tag) AS count
FROM tag_type
GROUP BY type
ORDER BY count;

-- Select the 3 columns desired
-- Join to the tag_company table
-- Join to the tag_type table
-- Filter to most common type
SELECT company.name, tag_type.tag, tag_type.type
FROM company
INNER JOIN tag_company
ON company.id = tag_company.company_id
INNER JOIN tag_type
ON tag_company.tag = tag_type.tag
WHERE type='cloud';

-- Use coalesce
-- Don't forget to count!
-- Group by what? (What are you counting by?)
-- Order results to see most common first
-- Limit results to get just the one value you want
SELECT COALESCE(industry, sector, 'Unknown') AS industry2, COUNT(*)
FROM fortune500
GROUP BY industry2
ORDER BY COUNT(*) DESC
LIMIT 1;

-- Select the original value
-- Cast profits_change
SELECT profits_change, CAST(profits_change AS INTEGER) AS profits_change_int
FROM fortune500;

-- Divide 10 by 3
-- Cast 10 as numeric and divide by 3
SELECT 10/3, 10::numeric/3;

SELECT
    '3.2'::NUMERIC,
    '-123'::NUMERIC,
    '1e3'::NUMERIC,
    '1e-3'::NUMERIC,
    '02314'::NUMERIC,
    '0002'::NUMERIC;

-- Select the count of each value of revenues_change
-- order by the values of revenues_change
SELECT revenues_change, COUNT(*)
FROM fortune500
GROUP BY revenues_change
ORDER BY COUNT(*);

-- Select the count of each revenues_change integer value
-- order by the values of revenues_change
SELECT revenues_change::INTEGER, COUNT(*)
FROM fortune500
GROUP BY revenues_change::INTEGER
ORDER BY COUNT(*);

-- Count rows 
SELECT COUNT(*)
FROM fortune500
WHERE revenues_change > 0;