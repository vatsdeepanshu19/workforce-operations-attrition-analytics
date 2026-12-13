# Suggested Power BI DAX measures

Assume tables are named `employees`, `monthly_workforce`, `employee_exits`, and `attendance`.

```DAX
Employee Records = DISTINCTCOUNT(employees[employee_id])

Exit Count = COUNTROWS(employee_exits)

Attendance Records = COUNTROWS(attendance)

Present Days =
CALCULATE(
    COUNTROWS(attendance),
    attendance[attendance_status] = "Present"
)

Present % = DIVIDE([Present Days], [Attendance Records], 0)

Active Workforce Records =
CALCULATE(
    COUNTROWS(monthly_workforce),
    monthly_workforce[employment_status] = "Active"
)
```

**Important:** `Active Workforce Records` counts monthly snapshot rows, not distinct people across all months. For a monthly headcount visual, put `snapshot_month` on the axis. Define attrition rate only after agreeing on a consistent denominator and period; this sample project uses synthetic data and an illustrative exit count, not an official HR metric.
