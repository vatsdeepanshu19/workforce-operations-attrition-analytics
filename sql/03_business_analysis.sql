-- 03_business_analysis.sql
-- Business analysis queries for PostgreSQL.
-- These are learning queries; understand each one before using it in an interview.

-- 1. Employee count by department
SELECT department, COUNT(*) AS employee_count
FROM employees
GROUP BY department
ORDER BY employee_count DESC;

-- 2. Employee count by location
SELECT location, COUNT(*) AS employee_count
FROM employees
GROUP BY location
ORDER BY employee_count DESC;

-- 3. Hiring trend by year
SELECT EXTRACT(YEAR FROM hire_date) AS hire_year, COUNT(*) AS hires
FROM employees
GROUP BY hire_year
ORDER BY hire_year;

-- 4. Exit count by exit type
SELECT exit_type, COUNT(*) AS exit_count
FROM employee_exits
GROUP BY exit_type
ORDER BY exit_count DESC;

-- 5. Exit count by reason
SELECT exit_reason, COUNT(*) AS exit_count
FROM employee_exits
GROUP BY exit_reason
ORDER BY exit_count DESC;

-- 6. Exit count by department
SELECT e.department, COUNT(*) AS exit_count
FROM employee_exits x
JOIN employees e ON x.employee_id = e.employee_id
GROUP BY e.department
ORDER BY exit_count DESC;

-- 7. Monthly workforce records by status
SELECT snapshot_month, employment_status, COUNT(*) AS employee_records
FROM monthly_workforce
GROUP BY snapshot_month, employment_status
ORDER BY snapshot_month, employment_status;

-- 8. Attendance distribution
SELECT attendance_status, COUNT(*) AS attendance_records
FROM attendance
GROUP BY attendance_status
ORDER BY attendance_records DESC;

-- 9. Attendance percentage by status (share of all attendance records)
SELECT attendance_status,
       COUNT(*) AS records,
       ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS percentage
FROM attendance
GROUP BY attendance_status
ORDER BY records DESC;

-- 10. Employee-level attendance summary
SELECT e.employee_id, e.employee_name, e.department,
       COUNT(*) AS attendance_days,
       SUM(CASE WHEN a.attendance_status = 'Present' THEN 1 ELSE 0 END) AS present_days,
       ROUND(100.0 * SUM(CASE WHEN a.attendance_status = 'Present' THEN 1 ELSE 0 END)
             / NULLIF(COUNT(*), 0), 2) AS present_percentage
FROM attendance a
JOIN employees e ON a.employee_id = e.employee_id
GROUP BY e.employee_id, e.employee_name, e.department
ORDER BY present_percentage DESC;

-- 11. Exit records with employee details
SELECT x.exit_id, x.exit_date, x.exit_type, x.exit_reason,
       e.employee_id, e.employee_name, e.department, e.location
FROM employee_exits x
JOIN employees e ON x.employee_id = e.employee_id
ORDER BY x.exit_date;

-- 12. Monthly headcount proxy (active records in each snapshot)
SELECT snapshot_month,
       COUNT(*) FILTER (WHERE employment_status = 'Active') AS active_records
FROM monthly_workforce
GROUP BY snapshot_month
ORDER BY snapshot_month;

-- =====================================================================
-- ATTRITION ANALYSIS (added)
-- Definition used: attrition rate % = exits in period / average headcount in period * 100
-- Headcount = employees on the monthly snapshot (employed at any point in that month,
-- including those on leave).
-- =====================================================================

-- 13. Exits per month
SELECT DATE_TRUNC('month', exit_date)::date AS exit_month,
       COUNT(*) AS exits
FROM employee_exits
GROUP BY 1
ORDER BY 1;

-- 14. Monthly attrition rate (two CTEs: exits and headcount, then joined)
WITH monthly_exits AS (
    SELECT DATE_TRUNC('month', exit_date)::date AS month,
           COUNT(*) AS exits
    FROM employee_exits
    GROUP BY 1
),
monthly_headcount AS (
    SELECT snapshot_month AS month,
           COUNT(*) AS headcount
    FROM monthly_workforce
    GROUP BY snapshot_month
)
SELECT h.month,
       h.headcount,
       COALESCE(x.exits, 0) AS exits,
       ROUND(100.0 * COALESCE(x.exits, 0) / h.headcount, 2) AS monthly_attrition_pct
FROM monthly_headcount h
LEFT JOIN monthly_exits x ON h.month = x.month
ORDER BY h.month;

-- 15. Annual attrition rate by department, ranked
--     average headcount = average of the 12 monthly department headcounts
WITH avg_headcount AS (
    SELECT department,
           ROUND(AVG(hc), 1) AS avg_headcount
    FROM (
        SELECT snapshot_month, department, COUNT(*) AS hc
        FROM monthly_workforce
        GROUP BY snapshot_month, department
    ) monthly
    GROUP BY department
),
dept_exits AS (
    SELECT e.department, COUNT(*) AS exits
    FROM employee_exits x
    JOIN employees e ON x.employee_id = e.employee_id
    GROUP BY e.department
)
SELECT a.department,
       d.exits,
       a.avg_headcount,
       ROUND(100.0 * d.exits / a.avg_headcount, 2) AS annual_attrition_pct,
       RANK() OVER (ORDER BY d.exits / a.avg_headcount DESC) AS attrition_rank
FROM avg_headcount a
JOIN dept_exits d ON a.department = d.department
ORDER BY attrition_rank;

-- 16. Company-wide annual attrition rate
WITH avg_hc AS (
    SELECT AVG(hc) AS avg_headcount
    FROM (
        SELECT snapshot_month, COUNT(*) AS hc
        FROM monthly_workforce
        GROUP BY snapshot_month
    ) monthly
)
SELECT (SELECT COUNT(*) FROM employee_exits) AS exits,
       ROUND(avg_headcount, 1) AS avg_headcount,
       ROUND(100.0 * (SELECT COUNT(*) FROM employee_exits) / avg_headcount, 2) AS annual_attrition_pct
FROM avg_hc;

-- 17. Tenure at exit by department (date arithmetic: date - date = days)
SELECT e.department,
       COUNT(*) AS exits,
       ROUND(AVG((x.exit_date - e.hire_date) / 365.25), 2) AS avg_tenure_years,
       ROUND(MIN((x.exit_date - e.hire_date) / 365.25), 2) AS min_tenure_years,
       ROUND(MAX((x.exit_date - e.hire_date) / 365.25), 2) AS max_tenure_years
FROM employee_exits x
JOIN employees e ON x.employee_id = e.employee_id
GROUP BY e.department
ORDER BY avg_tenure_years;

-- 18. Present percentage by department (only employees that have attendance rows)
SELECT e.department,
       COUNT(DISTINCT a.employee_id) AS employees_covered,
       COUNT(*) AS attendance_records,
       ROUND(100.0 * SUM(CASE WHEN a.attendance_status = 'Present' THEN 1 ELSE 0 END)
             / COUNT(*), 2) AS present_pct
FROM attendance a
JOIN employees e ON a.employee_id = e.employee_id
GROUP BY e.department
ORDER BY present_pct DESC;
