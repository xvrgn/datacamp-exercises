-- Select all columns
-- Select only records that begin with the word 'GOLD'
SELECT *
FROM film
WHERE title LIKE 'GOLD%';


-- Select only records that end with the word 'GOLD'
SELECT *
FROM film
WHERE title LIKE '%GOLD';


-- Select only records that contain the word 'GOLD'
SELECT *
FROM film
WHERE title LIKE '%GOLD%';


-- Select the film description as a tsvector
SELECT to_tsvector(description)
FROM film;


-- Select the title and description
-- Convert the title to a tsvector and match it against the tsquery
SELECT title, description
FROM film
WHERE to_tsvector(title) @@ to_tsquery('elf');


-- Create an enumerated data type, compass_position
-- Use the four cardinal directions
CREATE TYPE compass_position AS ENUM (
    'North',
    'South',
    'East',
    'West'
    );


-- Confirm the new data type is in the pg_type system table
SELECT typname
FROM pg_type
WHERE typname='compass_position'


-- Select the column name, data type and udt name columns
-- Filter by the rating column in the film table
SELECT column_name, data_Type, udt_name
FROM INFORMATION_SCHEMA.COLUMNS
WHERE table_name ='film' AND column_name='rating';

SELECT *
FROM pg_type
WHERE typname='mpaa_rating'


-- Select the film title and inventory ids
SELECT f.title, i.inventory_id
FROM film AS f
INNER JOIN inventory AS i ON f.film_id=i.film_id

-- Select the film title, rental and inventory ids
-- Determine whether the inventory is held by a customer
SELECT
    f.title,
    i.inventory_id,
    inventory_held_by_customer(i.inventory_id) AS held_by_cust
FROM film as f
INNER JOIN inventory AS i ON f.film_id=i.film_id;

-- Only include results where the held_by_cust is not null
SELECT
    f.title,
    i.inventory_id,
    inventory_held_by_customer(i.inventory_id) as held_by_cust
FROM film as f
INNER JOIN inventory AS i ON f.film_id=i.film_id
WHERE inventory_held_by_customer(i.inventory_id) IS NOT NULL;

-- Enable the pg_trgm extension
CREATE EXTENSION IF NOT EXISTS pg_trgm;

-- Select all rows extensions
SELECT *
FROM pg_extension;

-- Calculate the similarity
SELECT title, description, similarity(title, description)
FROM film;

-- Calculate the levenshtein distance
SELECT title, description, levenshtein(title, 'JET NEIGHBOR') AS distance
FROM film
ORDER BY 3;

-- Match "Astounding Drama" in the description
SELECT title, description
FROM film
WHERE to_tsvector(description) @@ to_tsquery('Astounding & Drama');

-- Calculate the similarity
SELECT title, description, similarity(description, 'Astounding Drama')
FROM film
WHERE to_tsvector(description) @@ to_tsquery('Astounding & Drama')
ORDER BY similarity(description, 'Astounding Drama') DESC;