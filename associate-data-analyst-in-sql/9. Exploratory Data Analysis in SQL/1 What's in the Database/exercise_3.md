## Join tables

Part of exploring a database is figuring out how tables relate to each other. The `company` and `fortune500` tables don't have a formal relationship between them in the database, but this doesn't prevent you from joining them.

To join the tables, you need to find a column that they have in common where the values are consistent across the tables. Remember: just because two tables have a column with the same name, it doesn't mean those columns necessarily contain compatible data. If you find more than one pair of columns with similar data, you may need to try joining with each in turn to see if you get the same number of results.

Reference the [entity relationship diagram](https://assets.datacamp.com/production/repositories/3567/datasets/be54d796caa17b30ad02d180eed75f067d4aa4f8/erdiagram.png) if needed.

#### Instructions and Solutions

##### ✅ Instruction 1/1
**Task:** Closely inspect the contents of the `company` and `fortune500` tables to find a column present in both tables that can also be considered to _uniquely identify_ each company.

**Task 2**: Join the `company` and `fortune500` tables with an `INNER JOIN`.
```sql
-- Table(s) to select from
SELECT company.name
FROM company
INNER JOIN fortune500
ON company.ticker = fortune500.ticker;
```

