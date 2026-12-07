# Interview talking points

## 60-second project explanation
“I built a workforce operations and attrition analytics case study using synthetic employee data. I structured four datasets: an employee master, monthly workforce snapshots, exit events and daily attendance records. I used PostgreSQL to perform data-quality checks and answer business questions around headcount, exits, attendance and workforce mix. I then designed a Power BI report with an employee dimension and separate fact tables, KPI cards, monthly trends and department-level breakdowns. I documented metric definitions and validated the report measures against SQL outputs. The data is synthetic, so the project demonstrates my analytical workflow rather than reporting results from a real employer.”

## Questions to prepare for
1. What business problem does the dashboard solve?
2. What is the grain of each table?
3. Why did you create a separate employee master?
4. What is the difference between a dimension and a fact table?
5. Why use `COUNT(DISTINCT employee_id)` for headcount?
6. What is the difference between `WHERE` and `HAVING`?
7. Why did you use `LEFT JOIN` for monthly exits against headcount?
8. What is a CTE and why is it useful?
9. How did you check for duplicate or missing records?
10. How did you define attendance rate and absence rate?
11. Why is the attendance sample not representative of the full workforce?
12. How would you define official attrition with HR stakeholders?
13. What is the difference between a calculated column and a measure in Power BI?
14. What is filter context?
15. Why use a star-schema-style model and single-direction relationships?
16. How did you validate Power BI numbers against SQL?
17. What limitations would you disclose to a stakeholder?
18. What would you add if real data were available?

## Honest answer about synthetic data
“The dataset is synthetic and created specifically for a portfolio demonstration. I have not used confidential company data. I chose this topic because workforce reporting is close to operational reporting workflows, and it let me demonstrate SQL, metric definition, data modelling and dashboard design.”

## Do not claim unless you have done it
- Do not claim you deployed a Power BI dashboard if you have not built it.
- Do not claim the data came from Cognizant or a client.
- Do not claim business impact, time savings or predictive accuracy that you did not measure.
- Do not describe descriptive analysis as machine learning or causal analysis.
