## Actors in comedies

In order to analyze the diversity of actors in comedies, first, report a list of actors who play in comedies and then, the number of actors for each nationality playing in comedies.

#### Instructions and Solutions

##### ✅ Instruction 1/4
**Task:** Select the records from the table actsin of all actors who play in a Comedy. Use the first letter of the table as an alias.
```sql
-- Select the records from the table `actsin` of all actors who play in a Comedy
SELECT * 
FROM actsin AS ai
LEFT JOIN movies AS m
ON ai.movie_id = m.movie_id
WHERE m.genre = 'Comedy';
```

##### ✅ Instruction 2/4
**Task:** Make a table of the records of actors who play in a Comedy and select only the actor with ID 1.
```sql
-- Select only the actor with ID 1
SELECT *
FROM actsin AS ai
LEFT JOIN movies AS m
ON m.movie_id = ai.movie_id
WHERE m.genre = 'Comedy'
AND ai.actor_id = 1; 
```

##### ✅ Instruction 3/4
**Task:** Create a list of all actors who play in a Comedy. Use the first letter of the table as an alias.
```sql
SELECT *
FROM actors AS a
WHERE EXISTS
	(SELECT *
	 FROM actsin AS ai
	 LEFT JOIN movies AS m
	 ON m.movie_id = ai.movie_id
	 WHERE m.genre = 'Comedy'
	 AND ai.actor_id = a.actor_id);
```

##### ✅ Instruction 4/4
**Task:** Report the nationality and the number of actors for each nationality.
```sql
-- Report the nationality and the number of actors for each nationality
SELECT a.nationality, COUNT(*) 
FROM actors AS a
WHERE EXISTS
	(SELECT ai.actor_id
	 FROM actsin AS ai
	 LEFT JOIN movies AS m
	 ON m.movie_id = ai.movie_id
	 WHERE m.genre = 'Comedy'
	 AND ai.actor_id = a.actor_id)
GROUP BY a.nationality;
```