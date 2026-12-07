# Power BI DAX measures

Create these measures after importing the four tables. Table and column names match the CSV headers.

```DAX
Latest Snapshot Date =
MAX ( monthly_workforce[snapshot_month] )

Latest Headcount =
VAR LatestDate = [Latest Snapshot Date]
RETURN
    CALCULATE (
        DISTINCTCOUNT ( monthly_workforce[employee_id] ),
        monthly_workforce[snapshot_month] = LatestDate
    )

Total Employees in Master =
DISTINCTCOUNT ( employees[employee_id] )

Total Exit Events =
COUNTROWS ( employee_exits )

Present Records =
CALCULATE (
    COUNTROWS ( attendance ),
    attendance[attendance_status] = "Present"
)

Absent Records =
CALCULATE (
    COUNTROWS ( attendance ),
    attendance[attendance_status] = "Absent"
)

Attendance Records =
COUNTROWS ( attendance )

Present Share =
DIVIDE ( [Present Records], [Attendance Records] )

Absent Share =
DIVIDE ( [Absent Records], [Attendance Records] )

Average Monthly Salary =
AVERAGE ( employees[monthly_salary] )

Scheduled Hours =
SUM ( attendance[scheduled_hours] )

Actual Hours =
SUM ( attendance[actual_hours] )

Monthly Attrition Proxy =
DIVIDE ( [Total Exit Events], [Latest Headcount] )
```

## Important DAX modelling notes
- Format `Present Share`, `Absent Share` and `Monthly Attrition Proxy` as percentages.
- The simple `Monthly Attrition Proxy` measure above is a high-level ratio and does not automatically calculate exits for the currently selected month against the corresponding month's average headcount. For a proper monthly trend visual, create a month-level measure using a dedicated date table and the agreed HR definition, or use the SQL output as a validated monthly fact table.
- `Latest Headcount` intentionally returns the latest snapshot overall. If you want slicers to control the snapshot month, use a different measure that respects the date filter.
- Validate DAX outputs against SQL before using them in a portfolio presentation.
