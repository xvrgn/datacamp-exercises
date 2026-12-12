## Group and recode values

There are almost 150 distinct values of `evanston311.category`. But some of these categories are similar, with the form "Main Category - Details". We can get a better sense of what requests are common if we aggregate by the main category.

To do this, create a temporary table `recode` mapping distinct `category` values to new, `standardized` values. Make the `standardized` values the part of the category before a dash (`'-'`). Extract this value with the `split_part()` function:

```
split_part(string text, delimiter text, field int)
```

You'll also need to do some additional cleanup of a few cases that don't fit this pattern.

Then the `evanston311` table can be joined to `recode` to group requests by the new `standardized` category values.

#### Instructions and Solutions

##### ✅ Instruction 1/4
**Task:** Create `recode` with a `standardized` column; use `split_part()` and then `rtrim()` to remove any remaining whitespace on the result of `split_part()`.
```SQL
-- Fill in the command below with the name of the temp table  
DROP TABLE IF EXISTS recode;  
  
-- Create and name the temporary table  
-- Write the select query to generate the table with distinct values of category and standardized values  
CREATE TEMP TABLE recode AS  
SELECT DISTINCT category, RTRIM(SPLIT_PART(category, '-', 1)) AS standardized  
FROM evanston311;  
  
-- Look at a few values before the next step  
SELECT DISTINCT standardized  
FROM recode  
WHERE standardized LIKE 'Trash%Cart'  
   OR standardized LIKE 'Snow%Removal%';
```

##### ✅ Instruction 2/4
**Task:** `UPDATE` `standardized` values `LIKE` `'Trash%Cart'` to 'Trash Cart'. `UPDATE` `standardized` values of 'Snow Removal/Concerns' and 'Snow/Ice/Hazard Removal' to 'Snow Removal'.
```SQL
-- Code from previous step  
DROP TABLE IF EXISTS recode;  
  
CREATE TEMP TABLE recode AS  
SELECT DISTINCT category, rtrim(split_part(category, '-', 1)) AS standardized  
FROM evanston311;  
  
-- Update to group trash cart values  
UPDATE recode  
SET standardized='Trash Cart'  
WHERE standardized LIKE 'Trash%Cart';  
  
-- Update to group snow removal values  
UPDATE recode  
SET standardized='Snow Removal'  
WHERE standardized LIKE 'Snow%Removal%';  
  
-- Examine effect of updates  
SELECT DISTINCT standardized  
FROM recode  
WHERE standardized LIKE 'Trash%Cart'  
   OR standardized LIKE 'Snow%Removal%';
```

##### ✅ Instruction 3/4
**Task:** `UPDATE` `recode` by setting `standardized` values of `'THIS REQUEST IS INACTIVE...Trash Cart'`, `'(DO NOT USE) Water Bill', 'DO NOT USE Trash'`, and `'NO LONGER IN USE'` to `'UNUSED'`.
```SQL
-- Code from previous step  
DROP TABLE IF EXISTS recode;  
  
CREATE TEMP TABLE recode AS  
SELECT DISTINCT category,  
                rtrim(split_part(category, '-', 1)) AS standardized  
FROM evanston311;  
  
UPDATE recode SET standardized='Trash Cart'  
WHERE standardized LIKE 'Trash%Cart';  
  
UPDATE recode SET standardized='Snow Removal'  
WHERE standardized LIKE 'Snow%Removal%';  
  
-- Update to group unused/inactive values  
UPDATE recode  
SET standardized = 'UNUSED'  
WHERE standardized IN ('THIS REQUEST IS INACTIVE...Trash Cart',  
                       '(DO NOT USE) Water Bill',  
                       'DO NOT USE Trash',  
                       'NO LONGER IN USE');  
  
-- Examine effect of updates  
SELECT DISTINCT standardized  
FROM recode  
ORDER BY standardized;
```

##### ✅ Instruction 4/4
**Task:** Now, join the `evanston311` and `recode` tables to count the number of requests with each of the `standardized` values. List the most common `standardized` values first.
```sql
-- Code from previous step  
DROP TABLE IF EXISTS recode;  
  
CREATE TEMP TABLE recode AS  
SELECT DISTINCT category,  
                rtrim(split_part(category, '-', 1)) AS standardized  
FROM evanston311;  
  
UPDATE recode SET standardized='Trash Cart'  
WHERE standardized LIKE 'Trash%Cart';  
  
UPDATE recode SET standardized='Snow Removal'  
WHERE standardized LIKE 'Snow%Removal%';  
  
UPDATE recode SET standardized='UNUSED'  
WHERE standardized IN ('THIS REQUEST IS INACTIVE...Trash Cart',  
                       '(DO NOT USE) Water Bill',  
                       'DO NOT USE Trash', 'NO LONGER IN USE');  
  
-- Select the recoded categories and the count of each  
-- From the original table and table with recoded values  
SELECT standardized, COUNT(*)  
FROM evanston311  
LEFT JOIN recode  
ON evanston311.category = recode.category  
GROUP BY standardized  
ORDER BY COUNT(*) DESC;
```