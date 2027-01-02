# DBMS Lab Experiments

| Experiment | SQL Script | Notes | Engine |
| --- | --- | --- | --- |
| Experiment 1 – DDL and DML Commands | [exp1.sql](Experiment%201%20%E2%80%93%20DDL%20and%20DML%20Commands/exp1.sql) | [Concepts.txt](Experiment%201%20%E2%80%93%20DDL%20and%20DML%20Commands/Concepts.txt) | MySQL / SQLite |
| Experiment 2 – Foreign Key and Referential Integrity | [exp2.sql](Experiment%202%20%E2%80%93%20Foreign%20Key%20and%20Referential%20Integrity/exp2.sql) | [concepts.txt](Experiment%202%20%E2%80%93%20Foreign%20Key%20and%20Referential%20Integrity/concepts.txt) | MySQL / SQLite |
| Experiment 3 – WHERE Clause, Aggregate Functions, GROUP BY and HAVING | [exp3.sql](Experiment%203%20%E2%80%93%20WHERE%20Clause,%20Aggregate%20Functions,%20GROUP%20BY%20and%20HAVING/exp3.sql) | [concepts.txt](Experiment%203%20%E2%80%93%20WHERE%20Clause,%20Aggregate%20Functions,%20GROUP%20BY%20and%20HAVING/concepts.txt) | MySQL / SQLite |
| Experiment 4 – Subqueries and Joins | [exp4.sql](Experiment%204%20%E2%80%93%20Subqueries%20and%20Joins/exp4.sql) | [concepts.txt](Experiment%204%20%E2%80%93%20Subqueries%20and%20Joins/concepts.txt) | MySQL / SQLite |
| Experiment 5 – Natural, Equi and Outer Joins | [exp5.sql](Experiment%205%20%E2%80%93%20Natural,%20Equi%20and%20Outer%20Joins/exp5.sql) | [concepts.txt](Experiment%205%20%E2%80%93%20Natural,%20Equi%20and%20Outer%20Joins/concepts.txt) | MySQL / SQLite |
| Experiment 6 – User-Defined Functions and Stored Procedures | [exp6.sql](Experiment%206%20%E2%80%93%20User-Defined%20Functions%20and%20Stored%20Procedures/exp6.sql) | [concepts.txt](Experiment%206%20%E2%80%93%20User-Defined%20Functions%20and%20Stored%20Procedures/concepts.txt) | MySQL only |
| Experiment 7 – DCL and TCL Commands | [exp7.sql](Experiment%207%20%E2%80%93%20DCL%20and%20TCL%20Commands/exp7.sql) | [concepts.txt](Experiment%207%20%E2%80%93%20DCL%20and%20TCL%20Commands/concepts.txt) | MySQL only |
| Experiment 8 – SQL Triggers | [exp8.sql](Experiment%208%20%E2%80%93%20SQL%20Triggers/exp8.sql) / [exp8_sqlite.sql](Experiment%208%20%E2%80%93%20SQL%20Triggers/exp8_sqlite.sql) | [concepts.txt](Experiment%208%20%E2%80%93%20SQL%20Triggers/concepts.txt) | MySQL (`exp8.sql`) / SQLite (`exp8_sqlite.sql`) |
| Experiment 9 – Views and Indexes | [exp9.sql](Experiment%209%20%E2%80%93%20Views%20and%20Indexes/exp9.sql) | [concepts.txt](Experiment%209%20%E2%80%93%20Views%20and%20Indexes/concepts.txt) | MySQL only (`SHOW INDEX` / `DROP INDEX ... ON`) |

## Running the scripts

For SQLite-compatible scripts (Experiments 1–5 and `exp8_sqlite.sql`), run locally without MySQL using Python's built-in `sqlite3`:

```powershell
python run_sqlite.py "Experiment 8 – SQL Triggers\exp8_sqlite.sql"
```

Experiments 6–9 (`exp6.sql`–`exp9.sql`) use MySQL-specific syntax (`DELIMITER`, `CREATE FUNCTION`, `CREATE PROCEDURE`, `CREATE USER`/`GRANT`/`REVOKE`, procedural `IF`/`ELSEIF` triggers, `SHOW INDEX` / `DROP INDEX ... ON`) and require MySQL 8.0.
