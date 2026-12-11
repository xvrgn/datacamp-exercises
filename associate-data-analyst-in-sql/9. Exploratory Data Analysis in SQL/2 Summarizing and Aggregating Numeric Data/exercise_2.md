## Explore with division

In exploring a new database, it can be unclear what the data means and how columns are related to each other.

What information does the `unanswered_pct` column in the `stackoverflow` table contain? Is it the percent of questions with the tag that are unanswered (unanswered ?s with tag/all ?s with tag)? Or is it something else, such as the percent of all unanswered questions on the site with the tag (unanswered ?s with tag/all unanswered ?s)?

Divide `unanswered_count` (unanswered ?s with tag) by `question_count` (all ?s with tag) to see if the value matches that of `unanswered_pct` to determine the answer.

#### Instructions and Solutions

##### ✅ Instruction 1/1
**Task 1:** Exclude rows where `question_count` is 0 to avoid a divide by zero error.
```sql
 -- Select rows where question_count is not 0
 WHERE question_count != 0
```

**Task 2:** Limit the result to 10 rows. 
```sql
LIMIT 10
```

**Final Query**
```sql
-- Divide unanswered_count by question_count
SELECT
	unanswered_count/question_count::numeric AS computed_pct, 
	unanswered_pct
 FROM stackoverflow
 WHERE question_count != 0
 LIMIT 10;
```