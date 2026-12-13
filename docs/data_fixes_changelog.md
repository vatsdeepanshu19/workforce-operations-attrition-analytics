# Data fixes changelog

The original CSVs are preserved in `data_original/`. The corrected files are in `data/`.

| # | Problem found | Rows affected | Fix |
|---|---|---|---|
| 1 | Employees with an exit record still marked `Active` | 64 | Status set to `Exited` |
| 2 | Monthly snapshot rows before the employee's hire month | 419 | Removed |
| 3 | Monthly snapshot rows after the employee's exit month | 283 | Removed |
| 4 | December snapshot incomplete (230 rows vs ~500 in other months) | 213 rows added | Rebuilt from each employee's last known department, location, status, FTE |
| 5 | Exit date earlier than hire date | 3 (E0150, E0234, E0167) | hire_date moved to one year before the exit date |
| 6 | Exit type contradicted exit reason (e.g. Voluntary + Performance) | 39 | Type derived from reason: Performance = Involuntary, others = Voluntary |
| 7 | Attendance before hire date or after exit date | 1,139 | Removed |
| 8 | README row counts wrong (5,230 and 9,900) | - | Corrected |

## Resulting row counts
| Table | Before | After |
|---|---|---|
| employees | 500 | 500 |
| monthly_workforce | 5,730 | 5,290 |
| employee_exits | 64 | 64 |
| attendance | 7,350 | 6,211 |

## Not changed (documented limitations)
- Attendance covers 132 of 500 employees and only Oct-Dec 2025.
- FTE varies month to month for the same employee.
- Employees hired in the hire month have status `Active` in that month's snapshot.

All fixes are verified by `sql/02_data_quality_checks.sql` checks 7-15, which return no rows on the corrected data.
