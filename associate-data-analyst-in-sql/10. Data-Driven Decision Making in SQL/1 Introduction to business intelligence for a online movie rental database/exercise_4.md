## Selecting movies

The table `movies` contains all movies available on the online platform.

#### Instructions and Solutions

##### ✅ Instruction 1/3
**Task:** Select all movies which are not dramas.
```sql
-- All genres except drama
SELECT *
FROM movies
WHERE genre <> 'Drama';
```

##### ✅ Instruction 2/3
**Task:** Select the movies 'Showtime', 'Love Actually' and 'The Fighter'.
```sql
-- Select all movies with the given titles
SELECT *
FROM movies
WHERE title IN ('Showtime', 'Love Actually', 'The Fighter');
```

##### ✅ Instruction 3/3
**Task:** Order the movies by increasing renting price.
```sql
-- Order the movies by increasing renting price
SELECT *
FROM movies
ORDER BY renting_price;
```