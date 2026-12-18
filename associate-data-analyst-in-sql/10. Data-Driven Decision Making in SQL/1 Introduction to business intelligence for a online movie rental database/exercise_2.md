## Exploring the table renting

The table renting includes all records of movie rentals. Each records has a unique ID `renting_id`. It also contains information about customers (`customer_id`) and which movies they watched (`movie_id`). Furthermore, customers can give a rating after watching the movie, and the day the movie was rented is recorded. 

#### Instructions and Solutions

##### ✅ Instruction 1/3
**Task:** Select all columns from `renting`
```sql
-- select all columns from renting
SELECT *
FROM renting;
```

##### ✅ Instruction 2/3
**Task:** Now select only those columns from `renting` which are needed to calculate the average rating per movie.
```sql
-- Select all columns needed to compute the average rating per movie
SELECT movie_id, rating
FROM renting;
```

##### ✅ Instruction 3/3
**Task:** In SQL missing values are coded with `null`. In which column of `renting` did you notice `null` values?
**Possible answers**
1. renting_id
2. customer_id
3. movie_id
4. rating

**Answer:** The column `rating` in the renting table has a lot of null values since not every customer gives a rating after watching a movie
