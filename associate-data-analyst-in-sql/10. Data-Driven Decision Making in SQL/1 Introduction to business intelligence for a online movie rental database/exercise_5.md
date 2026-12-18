## Select from renting

Only some users give a rating after watching a movie. Sometimes it is interesting to explore only those movie rentals where a rating was provided.

#### Instructions and Solutions

##### ✅ Instruction 1/1
**Task 1:** Select from table `renting` all movie rentals from 2018.
```sql
 -- Renting in 2018
SELECT *
FROM renting
WHERE date_renting BETWEEN '2018-01-01' AND '2018-12-31'
```


**Task 2:** Filter only those records which have a movie rating.
```sql
-- Rating exists
SELECT *
FROM renting
WHERE date_renting BETWEEN '2018-01-01' AND '2018-12-31'
AND rating IS NOT NULL; 
```
