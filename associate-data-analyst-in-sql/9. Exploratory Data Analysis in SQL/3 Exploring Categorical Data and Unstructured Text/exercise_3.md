## Trimming

Some of the `street` values in `evanston311` include house numbers with `#` or `/` in them. In addition, some street values end in a `.`.

Remove the house numbers, extra punctuation, and any spaces from the beginning and end of the `street` values as a first attempt at cleaning up the values.

#### Instructions and Solutions

##### ✅ Instruction 1/1
**Task 1:** Trim digits 0-9, `#`, `/`, `.`, and spaces from the beginning and end of `street`.
```SQL
trim(street, '0123456789 #/.') AS cleaned_street
```

**Task 2:** Select distinct original `street` value and the corrected `street` value.
```SQL
SELECT distinct street
FROM evanston311
```

**Task 3:** Order the results by the original `street` value.
```sql
ORDER BY street
```

**Final Query**
```sql
SELECT 
	DISTINCT street,
	trim(street, '0123456789 #/.') AS cleaned_street
FROM evanston311
ORDER BY street;
```