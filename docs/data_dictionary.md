# Data dictionary

## `employees.csv`
| Column | Type | Description |
|---|---|---|
| employee_id | Text | Synthetic unique employee key |
| department | Text | Department label |
| job_role | Text | Job role |
| location | Text | Work location |
| hire_date | Date | Hire date |
| employment_type | Text | Full-time or Contract |
| monthly_salary | Numeric | Fictional monthly salary in INR |

## `monthly_workforce.csv`
| Column | Type | Description |
|---|---|---|
| snapshot_month | Date | Month represented by the workforce snapshot |
| employee_id | Text | Employee key |
| department | Text | Department at snapshot |
| location | Text | Location at snapshot |
| job_role | Text | Job role at snapshot |
| monthly_salary | Numeric | Fictional monthly salary |

## `employee_exits.csv`
| Column | Type | Description |
|---|---|---|
| employee_id | Text | Employee key |
| exit_date | Date | Fictional exit date |
| exit_type | Text | Resignation, Termination or Personal Reasons |
| exit_reason | Text | Fictional reason category |

## `attendance.csv`
| Column | Type | Description |
|---|---|---|
| attendance_date | Date | Attendance date |
| employee_id | Text | Employee key |
| attendance_status | Text | Present, Absent, Leave or Holiday |
| scheduled_hours | Numeric | Scheduled hours |
| actual_hours | Numeric | Recorded actual hours |

## Grain
- `employees`: one row per employee.
- `monthly_workforce`: one row per employee per snapshot month.
- `employee_exits`: one row per employee exit event in this generated sample.
- `attendance`: one row per employee per attendance date in the sample.
