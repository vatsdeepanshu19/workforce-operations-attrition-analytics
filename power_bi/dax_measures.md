# Power BI DAX measures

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

