## Spotting character data problems

Explore the distinct values of the `street` column. Select each `street` value and the count of the number of rows with that value. Sort the results by street to see similar values near each other.

Look at the results.

**Which of the following is NOT an issue you see with the values of `street`?**

#### Instructions and Solutions

##### ✅ Instruction 1/1
**Possible answers:** 
1. The street suffix (e.g. Street, Avenue) is sometimes abbreviated
2. There are sometimes extra spaces at the beginning and end of values
3. House/street numbers sometimes appear in the column
4. Capitalization is not consistent across values
5. All of the above are potential problems

**Answer:**  `street` values do not have extra spaces. You could verify this with a `LIKE` query.

**Solution**
```SQL
SELECT DISTINCT street
FROM evanston311
WHERE street LIKE '% ' OR street LIKE ' %';
```