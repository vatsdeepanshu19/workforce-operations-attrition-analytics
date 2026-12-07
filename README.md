# Workforce Operations & Attrition Analytics

![Project](https://img.shields.io/badge/Project-Portfolio-blue)
![SQL](https://img.shields.io/badge/SQL-PostgreSQL-4169E1)
![BI](https://img.shields.io/badge/BI-Power%20BI-F2C811)
![Data](https://img.shields.io/badge/Data-Synthetic-orange)

## Project summary
An end-to-end workforce analytics portfolio case study. The project uses fictional employee, monthly workforce snapshot, exit-event and attendance data to explore headcount movement, attrition patterns, attendance and compensation.

**Important:** Every record in this repository is synthetic and generated for learning and demonstration. It is not Cognizant data, client data, or real employee information.

## Business problem
Operations leaders need a consistent view of workforce size, employee exits, attendance and workforce mix to identify where further investigation may be needed. This project demonstrates how a Data Analyst can structure source data, query it with SQL, define metrics and present findings in Power BI.

## Objectives
- Track monthly workforce headcount and department mix.
- Examine exit volumes, exit reasons and department-level patterns.
- Summarise attendance and absence patterns for a sampled population.
- Compare average monthly salary across departments.
- Build a reproducible SQL-to-Power BI analytical workflow.

## Dataset
| File | Rows | Description |
|---|---:|---|
| `data/employees.csv` | 500 | Employee master data |
| `data/monthly_workforce.csv` | 5,230 | Monthly employee snapshots |
| `data/employee_exits.csv` | 64 | Employee exit events |
| `data/attendance.csv` | 9,900 | Daily attendance sample |

### Data scope and caveats
- Employee master and workforce snapshots represent a fictional workforce.
- Monthly workforce snapshots cover January–December 2025.
- Attendance records cover 150 sampled employees from October–December 2025.
- Exit events are generated for demonstration and should not be interpreted as real-world benchmarks.
- Attendance rate is calculated as Present records divided by all attendance records in this sample. In a production report, holidays and approved leave may need to be excluded from the denominator depending on the agreed business definition.
- The monthly attrition proxy should be defined with HR stakeholders before being called an official attrition rate. This portfolio uses exits divided by the month's headcount as a simple proxy, not a universal HR standard.

## Repository structure
```text
workforce_operations_attrition_analytics/
├── data/
│   ├── employees.csv
│   ├── monthly_workforce.csv
│   ├── employee_exits.csv
│   └── attendance.csv
├── sql/
│   ├── 01_create_tables.sql
│   ├── 02_data_quality_checks.sql
│   └── 03_business_analysis.sql
├── power_bi/
│   ├── dax_measures.md
│   └── dashboard_blueprint.md
├── docs/
│   ├── data_dictionary.md
│   ├── metric_definitions.md
│   ├── findings_and_recommendations.md
│   └── interview_talking_points.md
├── .gitignore
└── README.md
```

## Tools
- PostgreSQL SQL: table design, joins, aggregations, CTEs, conditional aggregation and data quality checks.
- Power BI: data modelling, DAX measures, slicers, KPI cards and report visuals.
- CSV: source data exchange.

## Key analytical questions
1. How did monthly headcount change over the year?
2. Which departments had the largest headcount in the latest snapshot?
3. How many exit events were recorded, and how did they vary by month?
4. Which exit reasons appeared most often in the synthetic data?
5. What attendance and absence patterns appeared in the sampled records?
6. How did average monthly salary vary by department?

## Reproducing the analysis
1. Create a PostgreSQL database.
2. Run `sql/01_create_tables.sql`.
3. Import the four CSV files into the corresponding tables. Ensure date columns are parsed as `DATE`.
4. Run `sql/02_data_quality_checks.sql` and resolve any unexpected results.
5. Run `sql/03_business_analysis.sql`.
6. Import the tables into Power BI and follow `power_bi/dashboard_blueprint.md`.
7. Add measures from `power_bi/dax_measures.md`.
8. Validate dashboard totals against SQL outputs before publishing.

## Dashboard pages
1. **Workforce Overview:** latest headcount, monthly headcount trend, department and location distribution.
2. **Attrition Analysis:** exit volume by month, department and reason; show the metric definition clearly.
3. **Attendance Analysis:** present/absent/leave breakdown, attendance rate and absence rate; disclose sample scope.
4. **Workforce Mix & Compensation:** employee mix by role and employment type, average salary by department.

## Current data observations
These are descriptive outputs from the generated sample, not claims about a real employer:
- First monthly snapshot headcount: **415**.
- Latest monthly snapshot headcount (2025-12-01): **441**.
- Exit events in the generated file: **64**.
- Attendance records: **9,900**.
- Present share of attendance records: **89.1%**.
- Absent share of attendance records: **4.3%**.

See `docs/findings_and_recommendations.md` for interpretation and limitations.

## Resume wording
Use the following only after you have personally imported the data, run and understood the SQL, built the Power BI report, and validated the metrics:

**Workforce Operations & Attrition Analytics | PostgreSQL, Power BI**
- Analysed synthetic workforce data across 500 employee records, monthly headcount snapshots, exit events and attendance records using SQL.
- Developed SQL analyses using joins, aggregations, CTEs and conditional logic to examine headcount trends, employee exits, attendance and workforce mix.
- Built an interactive Power BI report with KPI cards, trend analysis and department-level views; validated key measures against SQL outputs.

If the dashboard is not yet built, do not use the third bullet as a completed achievement. Instead, list this as **Portfolio project (in progress)** or wait until the report is complete.

## Suggested GitHub repository description
`End-to-end workforce analytics case study using synthetic HR data, PostgreSQL SQL analysis and a Power BI dashboard blueprint to explore headcount, attrition, attendance and workforce mix.`

## Disclaimer
This is an independent learning project built with synthetic data. It is not affiliated with or endorsed by any employer. No confidential, proprietary or personally identifiable information is included.
