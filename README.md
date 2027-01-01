# DBMS Lab Experiments

| Experiment | SQL Script | Notes |
| --- | --- | --- |
| Experiment 1 – DDL and DML Commands | [exp1.sql](Experiment%201%20%E2%80%93%20DDL%20and%20DML%20Commands/exp1.sql) | [Concepts.txt](Experiment%201%20%E2%80%93%20DDL%20and%20DML%20Commands/Concepts.txt) |
| Experiment 2 – Foreign Key and Referential Integrity | [exp2.sql](Experiment%202%20%E2%80%93%20Foreign%20Key%20and%20Referential%20Integrity/exp2.sql) | [concepts.txt](Experiment%202%20%E2%80%93%20Foreign%20Key%20and%20Referential%20Integrity/concepts.txt) |
| Experiment 3 – WHERE Clause, Aggregate Functions, GROUP BY and HAVING | [exp3.sql](Experiment%203%20%E2%80%93%20WHERE%20Clause,%20Aggregate%20Functions,%20GROUP%20BY%20and%20HAVING/exp3.sql) | [concepts.txt](Experiment%203%20%E2%80%93%20WHERE%20Clause,%20Aggregate%20Functions,%20GROUP%20BY%20and%20HAVING/concepts.txt) |

## Running the scripts

Each `.sql` file is written for MySQL (`CREATE DATABASE` / `USE`). To run locally without MySQL using Python's built-in `sqlite3`:

```powershell
python run_sqlite.py "Experiment 1 – DDL and DML Commands\exp1.sql"
```
