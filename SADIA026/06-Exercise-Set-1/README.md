# 06 – Exercise Set 1: Basic INSERT Operations

Database: `DreamHome` (MySQL Community Server, run in MySQL Workbench)

- `exercise1.sql` – full solution for exercises 1.1–1.10 (runs top to bottom)
- `screenshots/` – query + result for each exercise (Output-log shots for 1.7–1.10)

| Exercise | Topic | Screenshot |
|---|---|---|
| Setup | Create DreamHome | `1.0_setup.jpg` |
| 1.1 | Insert a single record | `1.1.jpg` |
| 1.2 | Insert multiple records | `1.2.jpg` |
| 1.3 | Insert with NULL | `1.3.jpg` |
| 1.4 | Different column order | `1.4.jpg` |
| 1.5 | INSERT … SELECT into HighEarners | `1.5.jpg` |
| 1.6 | DEFAULT values (Product) | `1.6.jpg` |
| 1.7 | Duplicate key handling | `1.7_result.jpg`, `1.7_output.jpg` |
| 1.8 | Related tables (Department FK) | `1.8_result.jpg`, `1.8_output.jpg` |
| 1.9 | Conditional insert | `1.9_result.jpg`, `1.9_output.jpg` |
| 1.10 | Single vs bulk insert | `1.10_*.jpg` |

**1.10 result:** 2000 single inserts took 8.43 s; one bulk insert of 2000 rows took 30.68 ms (~275× faster).
