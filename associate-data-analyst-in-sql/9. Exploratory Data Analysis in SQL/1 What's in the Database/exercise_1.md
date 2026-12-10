## Explore table sizes

Let's start by exploring five related tables:

- `stackoverflow`: questions asked on [Stack Overflow](https://www.stackoverflow.com/) with certain tags
- `company`: information on companies related to tags in `stackoverflow`
- `tag_company`: links `stackoverflow` to `company`
- `tag_type`: type categories applied to tags in `stackoverflow`
- `fortune500`: information on top US companies

Count the number of columns in a table by selecting a few rows and manually counting the columns in the result.

**Which table has the most rows?**


#### Instructions and Solutions

##### ✅ Instruction 1/1
**Task:** Find the table with the most rows? Possible answers
1. `fortune500` has the most rows
2. `tag_company` has the most rows
3. `stackoverflow` has the most rows
4. `tag_type` has the most rows

Answer:  `stackoverflow` table has the most rows

Solution:
```sql
SELECT COUNT(*) FROM fortune500;         -- 500

SELECT COUNT(*) FROM tag_company;        -- 56

SELECT COUNT(*) FROM stackoverflow;      -- 45238

SELECT COUNT(*) FROM tag_type;           -- 61
```
