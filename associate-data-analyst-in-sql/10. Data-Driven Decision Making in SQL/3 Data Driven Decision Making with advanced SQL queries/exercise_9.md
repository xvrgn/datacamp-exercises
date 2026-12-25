## Young actors not coming from the USA

As you've just seen, the operators UNION and INTERSECT are powerful tools when you work with two or more tables. Identify actors who are not from the USA and actors who were born after 1990.

#### Instructions and Solutions

##### ✅ Instruction 1/4
**Task:** Report the name, nationality and the year of birth of all actors who are not from the USA.
```sql
-- Report the name, nationality and the year of birth
-- Of all actors who are not from the USA
SELECT name, nationality, year_of_birth
FROM actors
WHERE nationality <> 'USA';
```

##### ✅ Instruction 2/4
**Task:** Report the name, nationality and the year of birth of all actors who were born after 1990.
```sql
-- Born after 1990
SELECT name, 
       nationality, 
       year_of_birth
FROM actors
WHERE year_of_birth > 1990; 
```

##### ✅ Instruction 3/4
**Task:** Select all actors who are not from the USA and all actors who are born after 1990. 
```sql
-- Select all actors who are not from the USA and all actors who are born after 1990
SELECT name, nationality, year_of_birth
FROM actors
WHERE nationality <> 'USA'
UNION 
SELECT name, nationality, year_of_birth
FROM actors
WHERE year_of_birth > 1990;
```

##### ✅ Instruction 4/4
**Task:** Select all actors who are not from the USA and who are also born after 1990.
```sql
-- Select all actors who are not from the USA and who are also born after 1990
SELECT name, nationality, year_of_birth
FROM actors
WHERE nationality <> 'USA'
INTERSECT 
SELECT name, nationality, year_of_birth
FROM actors
WHERE year_of_birth > 1990;
```
