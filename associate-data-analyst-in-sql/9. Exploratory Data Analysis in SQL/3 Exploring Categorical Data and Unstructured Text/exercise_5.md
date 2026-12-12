## Concatenate strings

House number (`house_num`) and `street` are in two separate columns in `evanston311`. Concatenate them together with `concat()` with a space in between the values.

#### Instructions and Solutions

##### ✅ Instruction 1/1
**Task 1:** Concatenate `house_num`, a space `' '`, and `street` into a single value using the `concat()`.
```sql
CONCAT(house_num, ' ', street)
```

**Task 2:** Use a trim function to remove any spaces from the **start** of the concatenated value.
```sql
LTRIM(CONCAT(house_num, ' ', street))
```

**Final Query**
```sql
-- Concatenate house_num, a space, and street and trim spaces from the start of the result
SELECT LTRIM(CONCAT(house_num, ' ', street)) AS address
FROM evanston311;
```
