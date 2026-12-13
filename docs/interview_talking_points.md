# Interview talking points

- Project: Workforce Operations & Attrition Analytics.
- Goal: practice combining employee, monthly workforce, exit and attendance data to answer operational questions.
- Tools: PostgreSQL for table creation, validation and analysis; Power BI for data modelling and reporting.
- Data: entirely synthetic, created for portfolio demonstration.
- SQL concepts: primary and foreign keys, CHECK constraints, indexes, joins (inner and left), aggregation, HAVING, CASE, CTEs, window functions (SUM OVER, RANK), subqueries, COALESCE, NULLIF, DATE_TRUNC, date arithmetic.
- Data quality story: I audited the first version of the data, found logical errors that constraints cannot catch (e.g. people in snapshots after they left), fixed them, and wrote SQL checks (02 file, checks 7-15) that now catch them. See `docs/data_fixes_changelog.md`.
- Attrition: annual rate = exits / average monthly headcount; company-wide 14.5% on this synthetic data, highest in Finance.
- Explain one query end-to-end: business question → tables → join key → grouping → metric → validation.
- Be transparent that the dashboard is a blueprint until you build and test the `.pbix` report.
