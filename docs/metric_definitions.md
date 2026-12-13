# Metric definitions and cautions

- Employee records: distinct employee IDs in `employees`.
- Exit count: number of rows in `employee_exits` for the selected period.
- Attendance records: number of rows in `attendance`.
- Present days: attendance rows with status `Present`.
- Present percentage: present days divided by all attendance records in the selected context.

## Attrition rate (used in this project)
Attrition rate % = exits in the period / average headcount in the period x 100.
- Monthly: exits in the month / that month's headcount (monthly_workforce rows).
- Annual: total exits / average of the 12 monthly headcounts.
- Department version uses department exits and the department's average monthly headcount.
- Headcount includes employees on leave. It is a simplified measure, not an official HR figure.

A formal attrition rate usually needs a clearly defined period and average headcount denominator. Do not divide total exits by an arbitrary employee count and label it an official attrition rate. The sample data is synthetic and does not represent a real employer.
