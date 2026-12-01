# Lessons learned

Mistakes I made while learning, and the rule I use now so I don't make them again.

| Mistake | Rule now |
|---|---|
| Wrote `WHERE COUNT(*) > 3` | COUNT never goes in WHERE. Filters on counts go in **HAVING**, after GROUP BY. |
| Grouped by the count (`GROUP BY trade_count`) | Group by the column you want one row per. The SELECT column that isn't inside COUNT() goes in GROUP BY. |
| `SELECT department_name` but `GROUP BY department_id` | Group by the same column you show. |
| Skipped "highest first" in the question | Tick off every requirement in the question before submitting. |
| `ORDER BY DESC` with no column | ORDER BY always needs a column: `ORDER BY COUNT(*) DESC`. |
| Used DESC for A to Z | ASC = A to Z / smallest first. DESC = Z to A / largest first. |
| Forgot `FROM` while focusing on the hard part | Write the skeleton first, every time: SELECT, FROM, JOIN ... ON, WHERE, GROUP BY, HAVING, ORDER BY, LIMIT. |
| `SELECT *` + `GROUP BY` to remove duplicates | Select only the columns asked for. "No duplicates" -> `DISTINCT`. |
| Wrote `OR 'value'` without the column | Every condition is a full sentence: column + operator + value. |

**Clause order mnemonic:** *Sweaty Feet Will Give Horrible Odors Later*
(SELECT, FROM, WHERE, GROUP BY, HAVING, ORDER BY, LIMIT)

**The order SQL actually runs it:** FROM -> WHERE -> GROUP BY -> HAVING -> SELECT -> ORDER BY -> LIMIT.
That's why an alias from SELECT works in ORDER BY but not in WHERE or HAVING.
