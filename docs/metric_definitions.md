# Metric definitions

| Metric | Definition used in this portfolio | Important caveat |
|---|---|---|
| Headcount | Distinct employees in a monthly workforce snapshot | Use the latest snapshot for current headcount |
| Exit count | Count of rows in employee_exits | Counts generated exit events |
| Monthly attrition proxy | Monthly exit count divided by that month's snapshot headcount | A simplified proxy, not a universal HR definition |
| Present share | Present attendance records divided by all attendance records | Includes Leave and Holiday in denominator |
| Absent share | Absent attendance records divided by all attendance records | Confirm business denominator before production use |
| Average monthly salary | Arithmetic mean of monthly_salary by department | Synthetic amounts; not compensation benchmarking |

## How a real organisation might define attrition
A common convention is:
`Attrition rate = employees who exited during period / average headcount during period × 100`

However, organisations differ in treatment of voluntary/involuntary exits, transfers, contractors, and average headcount calculation. Always agree the definition with HR or Finance before reporting.
