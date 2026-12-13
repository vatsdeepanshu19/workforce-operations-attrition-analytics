# Workforce Operations & Attrition Analytics

![Project](https://img.shields.io/badge/Project-Portfolio-blue)
![SQL](https://img.shields.io/badge/SQL-PostgreSQL-4169E1)
![BI](https://img.shields.io/badge/BI-Power%20BI-F2C811)
![Data](https://img.shields.io/badge/Data-Synthetic-orange)

## Project summary
A workforce analytics portfolio case study. It uses fictional employee, monthly workforce snapshot, exit-event and attendance data to explore headcount movement, attrition rates, tenure at exit and attendance patterns, using PostgreSQL.

**Important:** Every record in this repository is synthetic and generated for learning and demonstration. It is not data from any employer or client, and it contains no real employee information.

## Business problem
Operations leaders need a consistent view of workforce size, employee exits and attendance to identify where further investigation may be needed. This project shows how to structure source data, validate it, query it with SQL and define attrition metrics.

## Objectives
- Track monthly workforce headcount and department mix.
- Calculate monthly, company-wide and department-level attrition rates.
- Examine exit reasons, exit types and tenure at exit.
- Summarise attendance and absence patterns for a sampled population.
- Validate data quality with structural and logical SQL checks.

## Dataset
| File | Rows | Description |
|---|---:|---|
| `data/employees.csv` | 500 | Employee master data |
| `data/monthly_workforce.csv` | 5,290 | Monthly employee snapshots (Jan-Dec 2025) |
| `data/employee_exits.csv` | 64 | Employee exit events |
| `data/attendance.csv` | 6,211 | Daily attendance sample |

### Data scope and caveats
- Monthly snapshots cover January-December 2025. An employee appears in a month if they were hired by the end of that month and had not exited before it began, so headcount means "employed at any point in the month" (includes people on leave).
- Attendance covers 132 sampled employees from October-December 2025 only.
- Exit type is derived from exit reason by a simple rule: Performance = Involuntary, every other reason = Voluntary.
- FTE values vary month to month for the same employee (synthetic noise).
- The dataset has no salary, compensation or employment-type fields.
- Attrition rate = exits in the period / average headcount in the period. This is a simple proxy and should be agreed with HR stakeholders before being called an official rate.
- Attendance "present rate" counts only Present records; Work From Home is counted separately.

### Data quality
The first version of the data contained logical errors (for example employees appearing in snapshots after they left). These were found with SQL checks and corrected. See `docs/data_fixes_changelog.md`. The original files are kept in `data_original/` for reference.

## Repository structure
```text
workforce_operations_attrition_analytics/
├── data/
│   ├── employees.csv
│   ├── monthly_workforce.csv
│   ├── employee_exits.csv
│   └── attendance.csv
├── data_original/            (first version, before corrections)
├── sql/
│   ├── 01_create_tables.sql
│   ├── 02_data_quality_checks.sql
│   └── 03_business_analysis.sql
├── power_bi/
│   ├── dax_measures.md
│   └── dashboard_blueprint.md
├── docs/
│   ├── data_dictionary.md
│   ├── data_fixes_changelog.md
│   ├── metric_definitions.md
│   ├── findings_and_recommendations.md
│   └── interview_talking_points.md
├── .gitignore
└── README.md
```

## Tools
- PostgreSQL: table design with constraints and indexes, joins, aggregations, CTEs, window functions (SUM OVER, RANK), conditional aggregation and data quality checks.
- Power BI: dashboard blueprint and DAX measures (design only, see status below).
- CSV: source data exchange.

## SQL overview
- `01_create_tables.sql`: four tables with primary keys, foreign keys, CHECK constraints and indexes.
- `02_data_quality_checks.sql`: 16 checks, including logical checks (exit before hire, snapshots after exit, status mismatches, abnormal monthly headcount).
- `03_business_analysis.sql`: 18 queries covering headcount, exits, attendance, monthly and department attrition rates, tenure at exit.

## Key analytical questions
1. How did monthly headcount change over the year?
2. What is the monthly and annual attrition rate?
3. Which departments have the highest attrition rate?
4. Which exit reasons appeared most often?
5. How long do employees stay before leaving?
6. What attendance and absence patterns appear in the sampled records?

## Reproducing the analysis
1. Create a PostgreSQL database.
2. Run `sql/01_create_tables.sql`.
3. Import the four CSV files into the matching tables (load `employees` first). Ensure date columns are parsed as `DATE`.
4. Run `sql/02_data_quality_checks.sql`. Checks 2-15 should return no rows.
5. Run `sql/03_business_analysis.sql`.

## Power BI status
`power_bi/` contains a dashboard blueprint and DAX measures. The report itself has not been built yet.

## Current data observations
Descriptive outputs from the generated sample, not claims about a real employer:
- Monthly headcount: **432** in January, **443** in December 2025.
- Exit events: **64**; 56 voluntary and 8 involuntary.
- Company-wide annual attrition: **14.5%** (64 exits / 440.8 average headcount).
- Highest department attrition: Finance **20.9%**; lowest: Human Resources **9.8%**.
- Average tenure at exit: about **4.1 years**.
- Attendance records: **6,211**. Present **70.9%**, Work From Home **18.0%**, Absent **6.1%**, Leave **5.0%**.

See `docs/findings_and_recommendations.md` for interpretation and limitations.

## Resume wording
**Workforce Operations & Attrition Analytics | PostgreSQL**
- Designed a PostgreSQL schema (keys, constraints, indexes) for synthetic workforce data covering 500 employees, monthly headcount snapshots, exit events and attendance records.
- Wrote 18 analysis queries using joins, CTEs, window functions and conditional aggregation to calculate monthly and department-level attrition rates, tenure at exit and attendance patterns.
- Audited the dataset with SQL validation checks, identified and corrected logical inconsistencies (e.g. employees in snapshots after exit), and documented each fix.

Add a Power BI bullet only after the report is actually built.

## Suggested GitHub repository description
`Workforce analytics case study using synthetic HR data and PostgreSQL: attrition rates, headcount trends, tenure at exit, attendance and data quality validation.`

## Disclaimer
This is an independent learning project built with synthetic data. It is not affiliated with or endorsed by any employer. No confidential, proprietary or personally identifiable information is included.
