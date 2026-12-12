## Shorten long strings

The `description` column of `evanston311` can be very long. You can get the length of a string with the `length()` function.

For displaying or quickly reviewing the data, you might want to only display the first few characters. You can use the `left()` function to get a specified number of characters at the start of each value.

To indicate that more data is available, concatenate `'...'` to the end of any shortened `description`. To do this, you can use a `CASE WHEN` statement to add `'...'` only when the string length is greater than 50.

Select the first 50 characters of `description` when `description` starts with the **_word_** "I".

#### Instructions and Solutions

##### ✅ Instruction 1/1
**Task 1:** Select the first 50 characters of `description` with `'...'` concatenated on the end where the `length()` of the `description` is greater than 50 characters. Otherwise just select the `description` as is.
```POSTGREsql
SELECT
    CASE WHEN length(description) > 50  
        THEN left(description, 50) || '...'  
        ELSE description  
    END  
```

**Task 2:** Select only descriptions that begin with the **_word_** 'I' and **not** the _letter_ 'I'.
- For example, you would want to select _"**I** like using SQL!"_, but would not want to select _"In this course we use SQL!"_.
```sql
 WHERE description LIKE 'I %'
```

**Final Query**
```sql
SELECT  
    CASEWHEN length(description) > 50  
        THEN left(description, 50) || '...'  
        ELSE description  
    END  
FROM evanston311  
WHERE description LIKE 'I %'  
ORDER BY description;
```