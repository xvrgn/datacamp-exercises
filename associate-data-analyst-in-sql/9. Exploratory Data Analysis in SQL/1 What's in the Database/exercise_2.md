## Count missing values

Which column of `fortune500` has the most missing values? To find out, you'll need to check each column individually, although here we'll check just two: `ticker` and `industry`.

**Course Note**: While you're unlikely to encounter this issue during this exercise, note that if you run a query that takes more than a few seconds to execute, your session may expire or you may be disconnected from the server. You will not have this issue with any of the exercise solutions, so if your session expires or disconnects, there's an error with your query.

#### Instructions and Solutions

##### ✅ Instruction 1/2
**Task:** Subtract the count of the non-null `ticker` values from the total number of rows in `fortune500`; alias the difference as `missing`.
```sql
SELECT COUNT(*) - COUNT(ticker) AS missing
FROM fortune500;
```

##### ✅ Instruction 2/2
**Task:** Repeat for the `industry` column: subtract the count of the non-null `industry` values from the total number of rows in `fortune500`; alias the difference as `missing`.
```sql
SELECT COUNT(*) - COUNT(industry) AS missing
FROM fortune500;
```
