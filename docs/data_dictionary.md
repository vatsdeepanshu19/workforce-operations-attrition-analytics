# Data dictionary

All data is synthetic and created for portfolio learning.

## employees.csv
- employee_id: unique synthetic employee key
- employee_name: generated display name
- department: department label
- job_level: role seniority band
- location: work location
- gender: synthetic category; use cautiously and avoid unsupported conclusions
- hire_date: hire date
- employment_status: `Active` or `Exited`. `Exited` exactly matches employees with a row in employee_exits.

## monthly_workforce.csv
- snapshot_month: first day of snapshot month
- employee_id: employee key
- department, location: attributes at snapshot time
- employment_status: `Active` or `On Leave`
- fte: full-time-equivalent fraction (0 < fte <= 1)

Row rule: an employee appears in a month if they were hired on or before the last day of that month and did not exit before the first day of that month. Headcount for a month therefore means "employed at any point in that month".

## employee_exits.csv
- exit_id: unique exit record key
- employee_id: employee key (one exit per employee)
- exit_date: exit date (never before hire_date)
- exit_type: `Voluntary` or `Involuntary`
- exit_reason: Personal Reasons, Relocation, Career Growth, Compensation, Performance

Rule: Performance = Involuntary; every other reason = Voluntary.

## attendance.csv
- attendance_id: unique attendance row key
- employee_id: employee key
- attendance_date: weekday date between the employee's hire date and exit date
- attendance_status: Present, Absent, Work From Home, or Leave

Coverage: 132 employees, 1 Oct - 23 Dec 2025 only.
