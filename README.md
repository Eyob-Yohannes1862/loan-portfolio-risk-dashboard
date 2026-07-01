# Loan Portfolio Risk Dashboard

A GitHub-ready Power BI and SQL portfolio project analysing default risk, risk-adjusted profitability, and potential customer churn.

![Dashboard overview](images/dashboard_overview.png)

## Business question
Which customer groups contribute most to default risk, reduced profitability, or potential churn?

## Headline findings
- High-risk loans recorded a 15.2% default rate versus 1.1% for low-risk loans.
- SME Loan generated the highest portfolio profit at $1,647,782, while Home Improvement contributed the least at $422,880.
- Addis Ababa had the highest regional default rate at 5.1%; Amhara was lowest at 3.6%.
- The highest-risk customer segment was Unemployed / 30-39, with a 15.0% default rate and 17.8% churn rate.

## Repository structure
- `data/raw/` — deliberately imperfect synthetic source files
- `data/processed/` — clean star-schema tables
- `sql/` — schema, cleaning, validation, and analytical queries
- `dax/` — Power BI measures
- `power_query/` — example M transformation workflow
- `docs/` — case study, data dictionary, and management brief
- `images/` — dashboard screenshots and model diagram
- `validation/` — expected KPI outputs for reconciliation

## Reproduce
1. Load processed CSV files into Power BI or PostgreSQL.
2. Create the relationships shown in `images/power_bi_model.png`.
3. Add the measures in `dax/measures.dax`.
4. Reconcile headline values against `validation/expected_kpis.json`.

## Integrity statement
All data are synthetic and created for portfolio demonstration. The project does not claim that a real lender reduced default or improved profit because of this analysis.
