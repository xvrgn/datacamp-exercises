## Measuring similarity between two strings

Now that you have enabled the `fuzzystrmatch` and `pg_trgm` extensions you can begin to explore their capabilities. First, we will measure the similarity between the title and description from the `film` table of the Sakila database.

#### Instructions and Solutions

##### ✅ Instruction 1/1
**Task:** Calculate the similarity between the title and description.
```sql
-- Calculate the similarity
SELECT title, description, similarity(title, description)
FROM film
```