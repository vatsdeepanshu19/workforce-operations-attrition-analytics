# Power BI dashboard blueprint

## 1. Data model
Recommended relationships:
- `employees[employee_id]` (1) → `monthly_workforce[employee_id]` (*)
- `employees[employee_id]` (1) → `employee_exits[employee_id]` (0/1)
- `employees[employee_id]` (1) → `attendance[employee_id]` (*)

Use single-direction filtering from `employees` to the fact tables. Avoid many-to-many relationships.

### Date modelling
Create a calendar table and mark it as the Date table. Because there are three different date roles, use separate role-playing date dimensions or inactive relationships with `USERELATIONSHIP` where appropriate:
- Snapshot date: `monthly_workforce[snapshot_month]`
- Exit date: `employee_exits[exit_date]`
- Attendance date: `attendance[attendance_date]`

Do not connect one Date table to all three fact date columns as active relationships simultaneously.

## 2. Page 1 — Workforce Overview
**KPI cards:** Latest Headcount, Total Employees in Master, Total Exit Events.
**Visuals:** monthly headcount line chart; latest headcount by department bar chart; latest headcount by location bar chart.
**Slicers:** department, location, employment type.

## 3. Page 2 — Attrition Analysis
**KPI cards:** Total Exit Events, Monthly Attrition Proxy (with definition visible).
**Visuals:** exit events by month; exit events by department; exit reasons.
**Slicers:** department, exit type, exit reason.
**Note:** Explain the denominator used. Do not call a proxy an official HR attrition rate.

## 4. Page 3 — Attendance Analysis
**KPI cards:** Present Share, Absent Share, Scheduled Hours, Actual Hours.
**Visuals:** attendance status distribution; absent share by month; present share by department.
**Slicers:** department, location, attendance date.
**Note:** Attendance data covers a sample of 150 employees from Oct-Dec 2025, not the whole workforce.

## 5. Page 4 — Workforce Mix & Compensation
**Visuals:** employee count by job role; employment type split; average monthly salary by department; salary distribution.
**Slicers:** department, location, employment type.

## 6. Design guidance
- Use a consistent layout grid and align KPI cards.
- Use clear titles that describe the question answered.
- Display salary in INR with sensible units.
- Keep colours consistent across pages and status categories.
- Add data scope and metric-definition notes in the report.
- Avoid excessive pie charts; prefer bars for comparisons.
- Add a last-refresh date and synthetic-data disclaimer.

## 7. Validation checklist
- Latest Headcount equals the distinct employee count in the latest monthly snapshot from SQL.
- Total Exit Events equals the row count in `employee_exits`.
- Attendance record count equals the row count in `attendance`.
- Present and absent shares reconcile to their SQL calculations.
- Average monthly salary agrees with SQL by department.
- Slicers do not create misleading totals due to date relationships.
