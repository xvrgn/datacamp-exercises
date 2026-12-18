## Examining annual rentals

You are asked to provide a report about the development of the company. Specifically, your manager is interested in the total number of movie rentals, the total number of ratings and the average rating of all movies since the beginning of 2019.

#### Instructions and Solutions

##### ✅ Instruction 1/4
**Task:** First, select all records of movie rentals since January 1st 2019.
```sql
-- Select all records of movie rentals since January 1st 2019
SELECT * 
FROM renting
WHERE date_renting >= '2019-01-01' 
```

##### ✅ Instruction 2/4
**Task:** count the number of movie rentals and calculate the average rating since the beginning of 2019.
```sql
 -- Count the total number of rented movies and add the average rating
SELECT COUNT(*), AVG(rating) 
FROM renting
WHERE date_renting >= '2019-01-01';
```

##### ✅ Instruction 3/4
**Task:** Use as alias column names number_renting and average_rating respectively.
```sql
SELECT COUNT(*) AS number_renting, AVG(rating) AS average_rating 
FROM renting
WHERE date_renting >= '2019-01-01';
```

##### ✅ Instruction 4/4
**Task:** Finally, count how many ratings exist since 2019-01-01.
```sql
-- Add the total number of ratings here.
SELECT 
    COUNT(*) AS number_renting, 
    AVG(rating) AS average_rating, 
    COUNT(rating) AS number_ratings
FROM renting
WHERE date_renting >= '2019-01-01';
```