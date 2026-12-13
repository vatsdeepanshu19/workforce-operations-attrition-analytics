-- 02_data_quality_checks.sql
-- Run after importing all four CSV files.

-- 1. Row counts
SELECT 'employees' AS table_name, COUNT(*) AS row_count FROM employees
UNION ALL
SELECT 'monthly_workforce', COUNT(*) FROM monthly_workforce
UNION ALL
SELECT 'employee_exits', COUNT(*) FROM employee_exits
UNION ALL
SELECT 'attendance', COUNT(*) FROM attendance;

-- 2. Duplicate employee IDs (should return no rows)
SELECT employee_id, COUNT(*)
FROM employees
GROUP BY employee_id
HAVING COUNT(*) > 1;

-- 3. Missing required employee fields
SELECT *
FROM employees
WHERE employee_id IS NULL
   OR employee_name IS NULL
   OR department IS NULL
   OR hire_date IS NULL;

-- 4. Check monthly workforce key uniqueness
SELECT snapshot_month, employee_id, COUNT(*)
FROM monthly_workforce
GROUP BY snapshot_month, employee_id
HAVING COUNT(*) > 1;

-- 5. Check for exit records without a matching employee
SELECT x.*
FROM employee_exits x
LEFT JOIN employees e ON x.employee_id = e.employee_id
WHERE e.employee_id IS NULL;

-- 6. Attendance status distribution
SELECT attendance_status, COUNT(*) AS records
FROM attendance
GROUP BY attendance_status
ORDER BY records DESC;

-- =====================================================================
-- LOGICAL CHECKS (added): constraints cannot catch these. All should return NO rows.
-- =====================================================================

-- 7. Employees who have an exit record but are not marked 'Exited'
SELECT e.employee_id, e.employment_status
FROM employees e
JOIN employee_exits x ON e.employee_id = x.employee_id
WHERE e.employment_status <> 'Exited';

-- 8. Employees marked 'Exited' with no exit record
SELECT e.employee_id
FROM employees e
LEFT JOIN employee_exits x ON e.employee_id = x.employee_id
WHERE e.employment_status = 'Exited'
  AND x.employee_id IS NULL;

-- 9. Exit date earlier than hire date
SELECT x.exit_id, x.employee_id, e.hire_date, x.exit_date
FROM employee_exits x
JOIN employees e ON x.employee_id = e.employee_id
WHERE x.exit_date < e.hire_date;

-- 10. Employee appears in a monthly snapshot before their hire month
SELECT w.snapshot_month, w.employee_id, e.hire_date
FROM monthly_workforce w
JOIN employees e ON w.employee_id = e.employee_id
WHERE w.snapshot_month < DATE_TRUNC('month', e.hire_date);

-- 11. Employee appears in a monthly snapshot after their exit month
SELECT w.snapshot_month, w.employee_id, x.exit_date
FROM monthly_workforce w
JOIN employee_exits x ON w.employee_id = x.employee_id
WHERE w.snapshot_month > DATE_TRUNC('month', x.exit_date);

-- 12. Attendance recorded before hire or after exit
SELECT a.attendance_id, a.employee_id, a.attendance_date
FROM attendance a
JOIN employees e ON a.employee_id = e.employee_id
LEFT JOIN employee_exits x ON a.employee_id = x.employee_id
WHERE a.attendance_date < e.hire_date
   OR (x.exit_date IS NOT NULL AND a.attendance_date > x.exit_date);

-- 13. Exit type that contradicts the exit reason
--     (rule used in this project: 'Performance' = Involuntary, every other reason = Voluntary)
SELECT exit_id, exit_type, exit_reason
FROM employee_exits
WHERE (exit_reason = 'Performance' AND exit_type <> 'Involuntary')
   OR (exit_reason <> 'Performance' AND exit_type <> 'Voluntary');

-- 14. Months whose headcount is unusually low compared with the average month
--     (would have flagged the broken December snapshot in the original data)
WITH monthly AS (
    SELECT snapshot_month, COUNT(*) AS headcount
    FROM monthly_workforce
    GROUP BY snapshot_month
)
SELECT snapshot_month, headcount
FROM monthly
WHERE headcount < 0.8 * (SELECT AVG(headcount) FROM monthly);

-- 15. Department or location in a snapshot that differs from the employee master record
SELECT w.snapshot_month, w.employee_id, w.department AS snapshot_dept, e.department AS master_dept
FROM monthly_workforce w
JOIN employees e ON w.employee_id = e.employee_id
WHERE w.department <> e.department
   OR w.location <> e.location;

-- 16. Attendance coverage: how many employees have any attendance rows?
--     (Known limitation: attendance exists only for a sample of employees, Oct-Dec 2025.)
SELECT COUNT(DISTINCT a.employee_id) AS employees_with_attendance,
       (SELECT COUNT(*) FROM employees) AS total_employees,
       MIN(a.attendance_date) AS first_date,
       MAX(a.attendance_date) AS last_date
FROM attendance a;
