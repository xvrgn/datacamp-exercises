## Exploring unstructured text

The `description` column of `evanston311` has the details of the inquiry, while the `category` column groups inquiries into different types. How well does the `category` capture what's in the `description`?

`LIKE` and `ILIKE` queries will help you find relevant descriptions and categories. Remember that with `LIKE` queries, you can include a `%` on each side of a word to find values that contain the word. For example:

```
SELECT category
  FROM evanston311
 WHERE category LIKE '%Taxi%';
```

`%` matches 0 or more characters.

Building up the query through the steps below, find inquires that mention trash or garbage in the description without trash or garbage being in the category. What are the most frequent categories for such inquiries?

#### Instructions and Solutions

##### ✅ Instruction 1/4
**Task:** Use `ILIKE` to count rows in `evanston311` where the description contains 'trash' or 'garbage' regardless of case.
```sql
-- Count rows  
-- Where description includes trash or garbage  
SELECT COUNT(*)  
FROM evanston311  
WHERE description ilike '%trash%'  
   OR description ilike '%garbage%';
```

##### ✅ Instruction 2/4
**Task:** `category` values are in title case. Use `LIKE` to find `category` values with 'Trash' or 'Garbage' in them.
```sql
-- Select categories containing Trash or Garbage  
SELECT category  
FROM evanston311  
WHERE category LIKE '%Trash%'  
   OR category LIKE '%Garbage%';
```
##### ✅ Instruction 3/4
**Task:** Count rows where the description includes 'trash' or 'garbage' but the category does not.
```sql
-- description contains trash or garbage (any case)  
-- category does not contain Trash or Garbage  
SELECT COUNT(*)  
FROM evanston311  
WHERE (description ILIKE '%trash%'  
           OR description ILIKE '%garbage%')  
  AND category NOT LIKE '%Trash%'  
  AND category NOT LIKE '%Garbage%';
```

##### ✅ Instruction 4/4
**Task:** Find the most common categories for rows with a `description` about trash that don't have a trash-related `category`.
```sql
-- Count rows with each category  
-- What are you counting?  
SELECT category, COUNT(*)  
FROM evanston311  
WHERE (description ILIKE '%trash%'  
    OR description ILIKE '%garbage%')  
  AND category NOT LIKE '%Trash%'  
  AND category NOT LIKE '%Garbage%'  
GROUP BY category  
ORDER BY COUNT(*) DESC  
LIMIT 10;
```