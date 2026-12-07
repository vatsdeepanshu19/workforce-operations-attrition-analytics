# Findings and recommendations (synthetic data)

## Descriptive outputs from the generated dataset
- First snapshot headcount: **415**.
- Latest snapshot headcount (2025-12-01): **441**.
- Exit events: **64**.
- Attendance rows: **9900**.
- Present share of attendance records: **89.11%**.
- Absent share of attendance records: **4.31%**.

### Latest snapshot headcount by department
| department       |   headcount |
|:-----------------|------------:|
| HR               |          85 |
| Finance          |          76 |
| Quality          |          74 |
| Customer Support |          72 |
| Operations       |          67 |
| Technology       |          67 |

### Exit reason counts
| exit_reason   |   exit_count |
|:--------------|-------------:|
| Compensation  |           18 |
| Career Growth |           14 |
| Workload      |           13 |
| Personal      |           13 |
| Relocation    |            6 |

### Average monthly salary by department (fictional INR)
| department       |   average_monthly_salary |
|:-----------------|-------------------------:|
| Customer Support |                  72974.2 |
| Finance          |                  72488.7 |
| Operations       |                  70635.5 |
| Technology       |                  68179.5 |
| Quality          |                  67486.1 |
| HR               |                  64899.8 |

## Recommendations for an analyst presenting this case
1. Start with the workforce trend and confirm the selected snapshot date.
2. Separate headcount movement from exit-event volume; they are related but not interchangeable.
3. Use department and location filters to identify where deeper investigation may be useful.
4. Treat exit reasons as descriptive categories, not proof of root cause.
5. Treat attendance patterns cautiously because only 150 employees are sampled and the attendance period is three months.
6. Avoid making causal claims such as “low salary caused attrition” unless supported by additional analysis.

## Limitations
- All records are synthetic.
- The dataset is designed for SQL and Power BI practice, not HR decision-making.
- Generated distributions are not representative of any particular industry or employer.
- Attendance coverage is partial.
- The attrition proxy is intentionally simple and must be replaced with an agreed definition in a real business context.
