# Findings and recommendations

All figures come from the corrected synthetic dataset (see `data_fixes_changelog.md`) and illustrate the method. They are not real company findings.

## 1. Which department has the highest attrition?
- Metric: annual attrition % = exits / average monthly headcount, Jan-Dec 2025 (query 15).
- Result: Finance 20.9% (17 exits), Customer Support 18.3%, Operations 14.9%, Technology 10.7%, Human Resources 9.8%.
- Interpretation: Finance and Customer Support lose a noticeably larger share of staff than HR or Technology.
- Recommendation: review role, workload and pay drivers in Finance and Customer Support first.
- Limitation: small counts (10-17 exits per department); synthetic data.

## 2. What is the overall attrition rate?
- Result: 64 exits / 440.8 average headcount = 14.52% for 2025 (query 16).

## 3. Is there a seasonal pattern?
- Result: monthly attrition is 0.5%-2.0%, peaking in September (9 exits, 2.04%) and lowest in January (0.46%) (query 14).
- Limitation: one year of data cannot show seasonality.

## 4. Why do people leave?
- Result: 56 of 64 exits (87.5%) are voluntary. Top reasons: Personal Reasons (17), Relocation (15), Career Growth (15) (queries 4-5).
- Limitation: exit type is derived from reason by rule, not recorded independently.

## 5. How long do people stay before leaving?
- Result: average tenure at exit is about 4.1 years; Customer Support is shortest (3.6) and Operations longest (5.0) (query 17).

## 6. Attendance
- Result: Present 70.9%, Work From Home 18.0%, Absent 6.1%, Leave 5.0% (query 9). Department differences are small (70.2%-72.6%, query 18).
- Limitation: only 132 of 500 employees and only Oct-Dec 2025; Work From Home is counted as not Present.
