# 🗃️ SQL Reference & Practice

![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=flat-square&logo=mysql&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-Reference-2F4F4F?style=flat-square)

A concise SQL reference for MySQL, maintained alongside my practice scripts.

**Contents:** Repository Files · Core Concepts · Joins · Key Differences · Examples · Execution Order · Good Practices

---

## 📂 Repository Files

| File | Area |
|---|---|
| `DDL-DML TASK.sql`, `DDLDMLTASK.sql` | DDL and DML |
| `JOINS.sql`, `JOINS_PRACTICE.sql`, `JOINS PRACTICE DDA.sql`, `Sailorsjoinques.sql` | Joins |
| `foreignkey_main.sql`, `foreignkey_maintask.sql` | Foreign keys |
| `dummy dataset.sql` | Sample data |

## 🧠 Core Concepts

| Area | Keywords |
|---|---|
| Data Definition | `CREATE` `ALTER` `DROP` `TRUNCATE` |
| Data Manipulation | `INSERT` `UPDATE` `DELETE` |
| Querying | `SELECT` `WHERE` `ORDER BY` `LIMIT` |
| Aggregation | `COUNT` `SUM` `AVG` `MIN` `MAX` `GROUP BY` `HAVING` |
| Constraints | `PRIMARY KEY` `FOREIGN KEY` `UNIQUE` `NOT NULL` `CHECK` `DEFAULT` |
| Advanced | Subqueries, CTEs, Window functions, Views, Indexes |
| Access and Transactions | `GRANT` `REVOKE` `COMMIT` `ROLLBACK` `SAVEPOINT` |

## 🔗 Joins

| Join | Result |
|---|---|
| `INNER JOIN` | Matching rows from both tables |
| `LEFT JOIN` | All left rows, plus matches |
| `RIGHT JOIN` | All right rows, plus matches |
| `CROSS JOIN` | Every combination of rows |
| Self join | A table joined to itself |

## ⚖️ Key Differences

| Compare | Difference |
|---|---|
| `WHERE` vs `HAVING` | `WHERE` filters rows before grouping; `HAVING` filters groups |
| `DELETE` vs `TRUNCATE` vs `DROP` | Removes selected or all rows; removes all rows; removes the table |
| `UNION` vs `UNION ALL` | `UNION` removes duplicates; `UNION ALL` keeps them |
| `RANK` vs `DENSE_RANK` | `RANK` leaves gaps after ties; `DENSE_RANK` does not |

## 💻 Examples

**Aggregation**
```sql
SELECT department, COUNT(*) AS total
FROM employees
GROUP BY department
HAVING COUNT(*) > 5;
```

**CTE with a window function (MySQL 8+)**
```sql
WITH ranked AS (
    SELECT name, department, salary,
           DENSE_RANK() OVER (PARTITION BY department ORDER BY salary DESC) AS rnk
    FROM employees
)
SELECT name, department, salary
FROM ranked
WHERE rnk = 1;
```

## ⚡ Logical Execution Order

`FROM / JOIN` → `WHERE` → `GROUP BY` → `HAVING` → `SELECT` → `DISTINCT` → `ORDER BY` → `LIMIT`

## ✅ Good Practices

- Select only the columns you need
- Use clear table aliases
- Run a `SELECT` with the same condition before `UPDATE` or `DELETE`
- Keep formatting consistent

---

**Author:** Mohammad Umar Khan 🚀
