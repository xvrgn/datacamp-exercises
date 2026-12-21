## Movies and actors

You are asked to give an overview of which actors play in which movie.

#### Instructions and Solutions

##### ✅ Instruction 1/1
**Task:** Create a list of actor names and movie titles in which they act. Make sure that each combination of actor and movie appears only once. Use as an alias for the table actsin the two letters ai.
```sql
-- Create a list of movie titles and actor names
SELECT a.name, m.title
 movie_id = ai.movie_id
LEFT JOIN actors AS a
    ON a.actor_id = ai.actor_id;
```