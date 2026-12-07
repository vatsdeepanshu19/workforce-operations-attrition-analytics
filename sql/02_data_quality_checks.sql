-- 02_data_quality_checks.sql
-- Run after importing all four CSV files.

-- Row counts
SELECT 'employees' AS table_name, COUNT(*) AS row_count FROM employees
UNION ALL
SELECT 'monthly_workforce', COUNT(*) FROM monthly_workforce
UNION ALL
SELECT 'employee_exits', COUNT(*) FROM employee_exits
UNION ALL
SELECT 'attendance', COUNT(*) FROM attendance;

-- Duplicate employee IDs in employee master (should return zero rows)
SELECT employee_id, COUNT(*)
FROM employees
GROUP BY employee_id
HAVING COUNT(*) > 1;

-- Duplicate employee/month snapshots (should return zero rows)
SELECT snapshot_month, employee_id, COUNT(*)
FROM monthly_workforce
GROUP BY snapshot_month, employee_id
HAVING COUNT(*) > 1;

-- Null checks on key fields
SELECT
    SUM(CASE WHEN employee_id IS NULL THEN 1 ELSE 0 END) AS null_employee_ids,
    SUM(CASE WHEN department IS NULL THEN 1 ELSE 0 END) AS null_departments
FROM employees;

-- Invalid attendance statuses (should return zero rows)
SELECT DISTINCT attendance_status
FROM attendance
WHERE attendance_status NOT IN ('Present', 'Absent', 'Leave', 'Holiday');

-- Attendance hours sanity check
SELECT *
FROM attendance
WHERE scheduled_hours < 0
   OR actual_hours < 0
   OR actual_hours > 24;

-- Orphaned foreign keys (should return zero rows)
SELECT mw.employee_id
FROM monthly_workforce mw
LEFT JOIN employees e ON e.employee_id = mw.employee_id
WHERE e.employee_id IS NULL;
