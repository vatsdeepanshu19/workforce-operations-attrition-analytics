# Power BI dashboard blueprint

This project package does not include a finished `.pbix` file. Build the report in Power BI Desktop.

## Page 1 — Workforce overview
- KPI cards: distinct employee records, exit count, attendance records, present percentage.
- Bar chart: employee records by department.
- Column chart: employee records by location.
- Line chart: active workforce snapshot records by month.

## Page 2 — Attrition analysis
- Exit count by department.
- Exit count by exit type.
- Exit count by exit reason.
- Exit detail table with employee, department, date and reason.

## Page 3 — Attendance analysis
- Attendance records by status.
- Present percentage by department.
- Employee-level attendance table.

## Model guidance
- Use `employees` as the employee dimension.
- Relate `employees[employee_id]` one-to-many to `monthly_workforce[employee_id]`, `employee_exits[employee_id]`, and `attendance[employee_id]`.
- Use a dedicated calendar table for robust time intelligence in a later iteration.
- Validate relationship directions and totals before publishing.
