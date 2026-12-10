## Foreign keys

Recall that foreign keys reference another row in the database via a unique ID. Values in a foreign key column are restricted to values in the referenced column OR `NULL`.

Using what you know about foreign keys, why can't the `tag` column in the `tag_type` table be a foreign key that references the `tag` column in the `stackoverflow` table?

Remember, you can reference the slides using the icon in the upper right of the screen to review the requirements for a foreign key.

#### Instructions and Solutions

##### ✅ Instruction 1/1
**Task:** Select possible answers
1. `stackoverflow.tag` is not a primary key
2. `tag_type.tag` contains `NULL` values
3. `stackoverflow.tag` contains duplicate values
4. `tag_type.tag` does not contain all the values in `stackoverflow.tag`

Answer: `stackoverflow.tag` contains duplicate values

Solution:
```SQL
-- check constraint tyoe
SELECT column_name, tc.constraint_type
FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE kc
INNER JOIN INFORMATION_SCHEMA.TABLE_CONSTRAINTS tc
USING(constraint_name)
WHERE kc.table_name = 'stackoverflow' AND kc.column_name = 'tag';

-- check if it containts null
SELECT COUNT(tag) AS null_count
FROM tag_type
WHERE tag IS NULL;

-- check for duplicate values
SELECT tag, COUNT(*) AS duplicates
FROM stackoverflow
GROUP BY tag
HAVING COUNT(*) > 1;

-- check both tables count
SELECT 
    COUNT(tag) AS tagType_count, 
    (SELECT COUNT(tag) FROM stackoverflow) AS stackoverflow_count
FROM tag_type;
```