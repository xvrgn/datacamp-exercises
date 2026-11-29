## User-defined data types

`ENUM` or enumerated data types are great options to use in your database when you have a column where you want to store a fixed list of values that rarely change. Examples of when it would be appropriate to use an `ENUM` include days of the week and states or provinces in a country.

Another example can be the directions on a compass (i.e., north, south, east and west.) In this exercise, you are going to create a new `ENUM` data type called `compass_position`.

#### Instructions and Solutions

##### ✅ Instruction 1/2
**Task:** Create a new enumerated data type called `compass_position`.  Use the four positions of a compass as the values.
```sql
-- Create an enumerated data type, compass_position
-- Use the four cardinal directions
CREATE TYPE compass_position AS ENUM (
    'North', 
    'South',
    'East', 
    'West'
);
```

##### ✅ Instruction 2/2
**Task:** Verify that the new data type has been created by looking in the `pg_type` system table.
```sql
-- Confirm the new data type is in the pg_type system table
SELECT typname
FROM pg_type
WHERE typname='compass_position';
```