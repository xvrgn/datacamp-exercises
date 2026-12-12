## Create a table with indicator variables

Determine whether medium and high priority requests in the `evanston311` data are more likely to contain requesters' contact information: an email address or phone number.

- Emails contain an @.
- Phone numbers have the pattern of three characters, dash, three characters, dash, four characters. For example: 555-555-1212.

Use `LIKE` to match these patterns. Remember `%` matches any number of characters (even 0), and `_` matches a single character. Enclosing a pattern in `%` (i.e. before and after your pattern) allows you to locate it within other text.

For example, `'%___.com%'`would allow you to search for a reference to a website with the top-level domain `'.com'` and at least three characters preceding it.

Create and store indicator variables for email and phone in a temporary table. `LIKE` produces True or False as a result, but casting a boolean (True or False) as an `integer` converts True to 1 and False to 0. This makes the values easier to summarize later.

#### Instructions and Solutions

##### ✅ Instruction 1/2
**Task:** 
- Create a temp table `indicators` from `evanston311` with three columns: `id`, `email`, and `phone`.
- Use `LIKE` comparisons to detect the email and phone patterns that are in the `description`, and cast the result as an integer with `CAST()`.
    - Your phone indicator should use a combination of underscores `_` and dashes `-` to represent a standard 10-digit phone number format.
    - Remember to start and end your patterns with `%` so that you can locate the pattern within other text
```sql
-- To clear table if it already exists  
DROP TABLE IF EXISTS indicators;  
  
-- Create the indicators temp table  
-- Create the email indicator (find @)  
-- Create the phone indicator  
CREATE TEMP TABLE indicators AS  
SELECT id,  
       CAST (description LIKE '%@%' AS integer) AS email,  
       CAST(description LIKE '%___-___-____%' AS integer) AS phone  
FROM evanston311;  
  
-- Inspect the contents of the new temp table  
SELECT *  
FROM indicators;
```


##### ✅ Instruction 2/2
**Task:** 
- Join the `indicators` table to `evanston311`, selecting the proportion of reports including an `email` or `phone` grouped by `priority`.
- Include adjustments to account for issues arising from integer division.
```SQL
-- To clear table if it already exists  
DROP TABLE IF EXISTS indicators;  
  
-- Create the temp table  
CREATE TEMP TABLE indicators AS  
SELECT id,  
       CAST (description LIKE '%@%' AS integer) AS email,  
       CAST (description LIKE '%___-___-____%' AS integer) AS phone  
FROM evanston311;  
  
-- Compute the proportion of rows with each indicator  
SELECT priority,  
         
       SUM(email)/COUNT(*)::NUMERIC AS email_prop,  
       SUM(phone)/COUNT(*)::NUMERIC AS phone_prop  
FROM evanston311  
LEFT JOIN indicators  
ON evanston311.id = indicators.id  
GROUP BY priority;
```