## Working with dates

For the analysis of monthly or annual changes, it is important to select data from specific time periods. You will select records from the table `renting` of movie rentals. The format of dates is `YYYY-MM-DD`.

#### Instructions and Solutions

##### ✅ Instruction 1/3
**Task:** Select all movies rented on October 9th, 2018.
```sql
-- Movies rented on October 9th, 2018
SELECT *
FROM renting
WHERE date_renting = '2018-10-09';
```

##### ✅ Instruction 2/3
**Task:** Select all records of movie rentals between beginning of April 2018 till end of August 2018.
```sql
-- from beginning April 2018 to end August 2018
SELECT *
FROM renting
WHERE date_renting BETWEEN '2018-04-01' AND '2018-08-31';
```

##### ✅ Instruction 3/3
**Task:** Put the most recent records of movie rentals on top of the resulting table and order them in decreasing order.
```sql
 -- Order by recency in decreasing order
SELECT *
FROM renting
WHERE date_renting BETWEEN '2018-04-01' AND '2018-08-31'
ORDER BY date_renting DESC;
```