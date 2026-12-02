# DreamHome SQL Exercise Set 1

**Student** ISLAM MD JIARUL (20243120027)

**Database** `DreamHome` on MySQL Community Server 8.0.46

Exercises 1.1–1.10 cover single-row and multi-row inserts, NULL values, column order, `INSERT ... SELECT`, defaults, duplicate prevention, a foreign key, a conditional insert, and a timing comparison.

## First run in PowerShell

Open PowerShell in `JIARUL027`. Run this read-only check and enter the MySQL password at the client's prompt.

```powershell
& 'C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe' --no-defaults --protocol=TCP --host=127.0.0.1 --port=3306 --user=root --password --execute="SELECT VERSION() AS server_version; SELECT SCHEMA_NAME FROM information_schema.SCHEMATA WHERE LOWER(SCHEMA_NAME) = 'dreamhome'; SELECT TABLE_NAME, TABLE_TYPE, ENGINE FROM information_schema.TABLES WHERE LOWER(TABLE_SCHEMA) = 'dreamhome' AND LOWER(TABLE_NAME) IN ('staff', 'highearners', 'product', 'department');"
```

Proceed only if this check succeeds and the final query finds none of the four assignment objects. The schema may be absent or already exist. If an assignment object exists, stop and review its definition and relevant assignment rows before seeking approval for any changes.

```powershell
& 'C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe' --no-defaults --protocol=TCP --host=127.0.0.1 --port=3306 --user=root --password --execute="source Exercise_Set_1.sql"
```

Use a fresh session and leave `--force` off. This is a first-run script. Its plain `CREATE TABLE` statements reject existing tables. Table creation commits separately from the sample data transaction, so an interrupted run may leave tables behind. If the run stops or reports an error, review the existing assignment tables before any retry.

## Assumptions

- Set 1 specifies the full records for John Smith and Jessica Thompson. Other staff details are sample data. The names Sarah Johnson and Peter Miller and Peter's ID also appear in later scenarios in the assignment.
- Staff department membership is optional. `D001` and its Operations department are examples. The conditional salary range is 25,000–60,000 inclusive and applies to the two candidates in Exercise 1.9.
- The example product defaults are zero stock and active status. `HighEarners` is a snapshot taken in Exercise 1.5.

## Verification

**PASS** for Exercises 1.1–1.10 in the student's manual run on MySQL Community Server 8.0.46. All exercises produced their expected outputs without SQL execution errors. One initial warning occurred. The database may already have existed, but the exact diagnostic was unavailable.

| Exercise | Verified result |
| --- | --- |
| 1.1 | `S001` is John Smith, Manager, with salary 45000.00 and DOB 1980-05-15. |
| 1.2 | The multi-row statement inserts five staff members, `S002`–`S006`. |
| 1.3 | `S007` has SQL NULL for salary. |
| 1.4 | `S008` is Jessica Thompson, Supervisor, with salary 38000.00 and DOB 1991-06-20. |
| 1.5 | `S001`, `S003`, `S004`, and `S008` are copied. Omitted, unexpected or mismatched, and duplicate counts are zero. |
| 1.6 | `P001` has stock 12 and active status 0. `P002` has stock 0 and active status 1. |
| 1.7 | The duplicate attempt inserts zero rows and the original `S001` values are preserved. |
| 1.8 | `S009` joins to Operations through department `D001`. |
| 1.9 | One row is inserted. `S010` is present and `S011` is absent. |
| 1.10 | Each temporary table contains 12 identical records and the mismatch count is zero. The final queries show 10 staff and the four snapshot rows. |

Final row counts were **10** in `Staff`, **4** in `HighEarners`, **2** in `Product`, and **1** in `Department`.

The student's separate `SHOW CREATE TABLE` checks confirmed the following.

- Primary keys are `Staff.staff_id`, `Department.department_id`, and `Product.product_id`.
- `Staff.department_id` references `Department.department_id`.
- `Staff.salary` is nullable `DECIMAL(10,2)` and `Staff.dob` is `DATE NOT NULL`.
- `Product.stock_quantity` is `INT UNSIGNED NOT NULL DEFAULT 0` and `Product.is_active` is `TINYINT(1) NOT NULL DEFAULT 1`.
- The definitions used InnoDB and `utf8mb4`. The SQL inherits the database character set.

## Benchmark results

| Method | Records | Elapsed time |
| --- | ---: | ---: |
| Individual INSERT statements | 12 | 4,260 µs (4.260 ms) |
| One bulk INSERT statement | 12 | 1,283 µs (1.283 ms) |

The benchmark found zero mismatched records. Bulk insertion was approximately **3.32×** as fast, with a **69.88%** reduction in elapsed time. Both phases used identical indexed InnoDB temporary tables and included one transaction and one commit. The timings include client/server round trips.

This was one small run, with individual inserts measured first. Results can vary with dataset size, transaction configuration, and system conditions.
