## Summarize the distribution of numeric values

Was 2017 a good or bad year for revenue of Fortune 500 companies? Examine how revenue changed from 2016 to 2017 by first looking at the distribution of `revenues_change` and then counting companies whose revenue increased.

#### Instructions and Solutions

##### ✅ Instruction 1/3
**Task:** Use `GROUP BY` and `count()` to examine the values of `revenues_change`. Order the results by `revenues_change` to see the distribution.
```SQL
-- Select the count of each value of revenues_change
-- order by the values of revenues_change
SELECT revenues_change, COUNT(*)
FROM fortune500
GROUP BY revenues_change
ORDER BY COUNT(*);
```
##### ✅ Instruction 2/3
**Task:** Repeat step 1, but this time, cast revenues_change as an integer to reduce the number of different values.
```SQL
-- Select the count of each revenues_change integer value
-- order by the values of revenues_change
SELECT revenues_change::INTEGER, COUNT(*)
FROM fortune500
GROUP BY revenues_change::INTEGER
ORDER BY COUNT(*);
```
##### ✅ Instruction 3/3
**Task:** How many of the Fortune 500 companies had revenues increase in 2017 compared to 2016? To find out, count the rows of `fortune500` where `revenues_change` indicates an increase.
```SQL
-- Count rows 
SELECT COUNT(*)
FROM fortune500
 -- Where...
WHERE revenues_change > 0;
```