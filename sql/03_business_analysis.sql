-- 03_business_analysis.sql
-- PostgreSQL queries for the core business questions.

-- Q1. Monthly headcount trend
SELECT snapshot_month,
       COUNT(DISTINCT employee_id) AS headcount
FROM monthly_workforce
GROUP BY snapshot_month
ORDER BY snapshot_month;

-- Q2. Latest headcount by department
WITH latest_snapshot AS (
    SELECT MAX(snapshot_month) AS snapshot_month
    FROM monthly_workforce
)
SELECT mw.department,
       COUNT(DISTINCT mw.employee_id) AS headcount
FROM monthly_workforce mw
JOIN latest_snapshot ls
  ON mw.snapshot_month = ls.snapshot_month
GROUP BY mw.department
ORDER BY headcount DESC;

-- Q3. Latest headcount by location
SELECT location,
       COUNT(DISTINCT employee_id) AS headcount
FROM monthly_workforce
WHERE snapshot_month = (SELECT MAX(snapshot_month) FROM monthly_workforce)
GROUP BY location
ORDER BY headcount DESC;

-- Q4. Exit events by month
SELECT DATE_TRUNC('month', exit_date)::date AS exit_month,
       COUNT(*) AS exit_count
FROM employee_exits
GROUP BY 1
ORDER BY 1;

-- Q5. Exit events by department
SELECT e.department,
       COUNT(*) AS exit_count
FROM employee_exits x
JOIN employees e
  ON x.employee_id = e.employee_id
GROUP BY e.department
ORDER BY exit_count DESC;

-- Q6. Exit reasons
SELECT exit_reason,
       COUNT(*) AS exit_count
FROM employee_exits
GROUP BY exit_reason
ORDER BY exit_count DESC;

-- Q7. Average monthly salary by department
SELECT department,
       ROUND(AVG(monthly_salary), 2) AS average_monthly_salary
FROM employees
GROUP BY department
ORDER BY average_monthly_salary DESC;

-- Q8. Attendance status distribution
SELECT attendance_status,
       COUNT(*) AS record_count,
       ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS share_pct
FROM attendance
GROUP BY attendance_status
ORDER BY record_count DESC;

-- Q9. Attendance and absence rate by department.
-- Here the denominator includes all recorded statuses. Confirm the definition
-- with stakeholders before excluding Leave/Holiday in a real business setting.
SELECT e.department,
       COUNT(*) AS total_records,
       ROUND(100.0 * SUM(CASE WHEN a.attendance_status = 'Present' THEN 1 ELSE 0 END)
             / NULLIF(COUNT(*), 0), 2) AS present_share_pct,
       ROUND(100.0 * SUM(CASE WHEN a.attendance_status = 'Absent' THEN 1 ELSE 0 END)
             / NULLIF(COUNT(*), 0), 2) AS absent_share_pct
FROM attendance a
JOIN employees e
  ON a.employee_id = e.employee_id
GROUP BY e.department
ORDER BY present_share_pct DESC;

-- Q10. Monthly attendance pattern
SELECT DATE_TRUNC('month', attendance_date)::date AS attendance_month,
       COUNT(*) AS total_records,
       SUM(CASE WHEN attendance_status = 'Present' THEN 1 ELSE 0 END) AS present_records,
       SUM(CASE WHEN attendance_status = 'Absent' THEN 1 ELSE 0 END) AS absent_records,
       ROUND(100.0 * SUM(CASE WHEN attendance_status = 'Absent' THEN 1 ELSE 0 END)
             / NULLIF(COUNT(*), 0), 2) AS absent_share_pct
FROM attendance
GROUP BY 1
ORDER BY 1;

-- Q11. Employee-level absence share; flag above 8% for review.
-- This is a descriptive screening threshold, not a disciplinary rule.
SELECT employee_id,
       COUNT(*) AS recorded_days,
       SUM(CASE WHEN attendance_status = 'Absent' THEN 1 ELSE 0 END) AS absent_days,
       ROUND(100.0 * SUM(CASE WHEN attendance_status = 'Absent' THEN 1 ELSE 0 END)
             / NULLIF(COUNT(*), 0), 2) AS absence_share_pct
FROM attendance
GROUP BY employee_id
HAVING 100.0 * SUM(CASE WHEN attendance_status = 'Absent' THEN 1 ELSE 0 END)
       / NULLIF(COUNT(*), 0) > 8
ORDER BY absence_share_pct DESC;

-- Q12. Monthly exits and a simple attrition proxy.
-- Proxy = exits in month / headcount snapshot for that month.
-- It is not a universal or official attrition formula.
WITH monthly_headcount AS (
    SELECT snapshot_month,
           COUNT(DISTINCT employee_id) AS headcount
    FROM monthly_workforce
    GROUP BY snapshot_month
),
monthly_exits AS (
    SELECT DATE_TRUNC('month', exit_date)::date AS exit_month,
           COUNT(*) AS exit_count
    FROM employee_exits
    GROUP BY 1
)
SELECT h.snapshot_month,
       h.headcount,
       COALESCE(x.exit_count, 0) AS exit_count,
       ROUND(100.0 * COALESCE(x.exit_count, 0)
             / NULLIF(h.headcount, 0), 2) AS monthly_attrition_proxy_pct
FROM monthly_headcount h
LEFT JOIN monthly_exits x
  ON x.exit_month = h.snapshot_month
ORDER BY h.snapshot_month;
