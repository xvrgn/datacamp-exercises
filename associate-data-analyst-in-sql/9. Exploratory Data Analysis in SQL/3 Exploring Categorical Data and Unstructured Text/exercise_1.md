## Count the categories

In this chapter, we'll be working mostly with the Evanston 311 data in table `evanston311`. This is data on help requests submitted to the city of Evanston, IL.

This data has several character columns. Start by examining the most frequent values in some of these columns to get familiar with the common categories.

#### Instructions and Solutions

##### ✅ Instruction 1/4
**Task:** How many rows does each `priority` level have?
```sql
-- Select the count of each level of priority
SELECT priority, COUNT(*)
FROM evanston311
GROUP BY priority;
```
##### ✅ Instruction 2/4
**Task:** How many distinct values of `zip` appear in at least 100 rows?
```SQL
-- Find values of zip that appear in at least 100 rows  
-- Also get the count of each value  
SELECT zip, COUNT(*)  
FROM evanston311  
GROUP BY zip  
HAVING COUNT(*) >= 100;
```
##### ✅ Instruction 3/4
**Task:** How many distinct values of `source` appear in at least 100 rows?
```SQL
-- Find values of source that appear in at least 100 rows  
-- Also get the count of each value  
SELECT DISTINCT source, COUNT(*)  
FROM evanston311  
GROUP BY source  
HAVING COUNT(*) > 100;
```
##### ✅ Instruction 4/4
**Task:** Select the five most common values of `street` and the count of each.
```SQL
-- Find the 5 most common values of street and the count of each  
SELECT street, COUNT(*)  
FROM evanston311  
GROUP BY street  
ORDER BY COUNT(*) DESC  
LIMIT 5;
```