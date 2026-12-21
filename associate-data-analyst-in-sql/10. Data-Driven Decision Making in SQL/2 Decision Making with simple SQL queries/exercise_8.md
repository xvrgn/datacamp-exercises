## Age of actors from the USA

Now you will explore the age of American actors and actresses. Report the date of birth of the oldest and youngest US actor and actress

#### Instructions and Solutions

##### ✅ Instruction 1/1
**Task 1:** Create a subsequent SELECT statements in the FROM clause to get all information about actors from the USA.
```sql
-- Use a subsequent SELECT to get all information about actors from the USA
FROM 
    (SELECT *
    FROM actors
    WHERE nationality = 'USA')
```

**Task 2:** Give the subsequent SELECT statement the alias a.
```sql
-- Give the table the name a
FROM 
    (SELECT *
    FROM actors
    WHERE nationality = 'USA') AS a
```

**Task 3:** Report for actors from the USA the year of birth of the oldest and the year of birth of the youngest actor and actress.
```sql
-- Report for male and female actors from the USA
-- The year of birth of the oldest actor
-- The year of birth of the youngest actor
SELECT gender,
       MAX(a.year_of_birth),
       MIN(a.year_of_birth)
FROM
   (SELECT *
   FROM actors
   WHERE nationality = 'USA')
   AS a
GROUP BY gender;
```