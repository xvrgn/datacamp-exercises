## Effects of casting

When you cast data from one type to another, information can be lost or changed. See how the casting changes values and practice casting data using the `CAST()` function and the `::` syntax.

```
SELECT CAST(value AS new_type);

SELECT value::new_type;
```

#### Instructions and Solutions

##### ✅ Instruction 1/3
**Task:** Select `profits_change` and `profits_change` cast as `integer` from `fortune500`. Look at how the values were converted.
```SQL
-- Select the original value
-- Cast profits_change
SELECT profits_change, CAST(profits_change AS INTEGER) AS profits_change_int
FROM fortune500;
```

##### ✅ Instruction 2/3
**Task:**  Compare the results of casting of dividing the _integer value 10_ by 3 to the result of dividing the _numeric value 10_ by 3.
```sql
-- Divide 10 by 3
-- Cast 10 as numeric and divide by 3
SELECT 10/3, 10::numeric/3;
```
##### ✅ Instruction 3/3
**Task:** Now cast numbers that appear as text as `numeric`. Note: `1e3` is scientific notation.
```sql
SELECT '3.2'::NUMERIC,
       '-123'::NUMERIC,
       '1e3'::NUMERIC,
       '1e-3'::NUMERIC,
       '02314'::NUMERIC,
       '0002'::NUMERIC;
```