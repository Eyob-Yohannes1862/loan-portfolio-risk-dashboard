# Loan Portfolio Risk Dashboard: Identifying High-Risk Customer Segments

## The problem
A fictional retail lender needed to identify which customer groups contributed most to default risk, weak risk-adjusted profitability, and potential churn. The management decision was not simply whether to lend more or less, but where underwriting, pricing, retention, and collection attention should be concentrated.

## The data
The project uses a reproducible synthetic dataset generated for portfolio demonstration. It contains:

- 2,600 customer records
- 3,600 loan records across four products
- 56,826 scheduled payment records
- A reporting period from January 2023 through December 2025

The raw files deliberately contain duplicate rows, inconsistent category labels, whitespace, mixed case, and selected missing values. Processed files preserve a clean star-schema structure.

## My role
I designed the data model, generated and documented the synthetic data, cleaned and validated the tables, wrote the SQL analysis, defined the Power BI measures, segmented customer risk, and designed the dashboard views.

## Process
1. Inspected primary keys, nulls, ranges, category consistency, and referential integrity.
2. Removed duplicate customer and loan records.
3. Standardised region, product, employment, and channel labels.
4. Converted dates and numeric fields to analysis-ready types.
5. Modelled `DimCustomer`, `FactLoan`, `FactPayment`, and a calendar table.
6. Defined default, churn, expected-loss, net-profit, and risk-segment measures.
7. Validated aggregate Power BI measures against SQL query outputs.

## Dashboard
The overview page shows portfolio size, default rate, risk-adjusted profit, potential churn, product performance, regional risk, and the relationship between credit score and debt burden. The segment page isolates groups with high default, weak profitability, and high potential churn.

## Findings
- High-risk loans recorded a 15.2% default rate versus 1.1% for low-risk loans.
- SME Loan generated the highest portfolio profit at $1,647,782, while Home Improvement contributed the least at $422,880.
- Addis Ababa had the highest regional default rate at 5.1%; Amhara was lowest at 3.6%.
- The highest-risk customer segment was Unemployed / 30-39, with a 15.0% default rate and 17.8% churn rate.

## Recommendations
1. Tighten underwriting or require additional verification for high-risk combinations of weak credit, high debt burden, and unstable employment.
2. Review pricing and acquisition strategy for products that produce weak risk-adjusted profit rather than judging products by revenue alone.
3. Create targeted early-warning monitoring for customers accumulating late payments before formal default.
4. Separate retention activity from credit-risk action: some customers are profitable but at risk of leaving, while others require collection or exposure reduction.

## Limitations
This is a synthetic portfolio, not a live lender implementation. The model demonstrates analytical logic but does not prove causal relationships or real-world loss reduction. Churn is represented as a modelled indicator. A production deployment would require validated behavioural data, regulatory review, fairness testing, and out-of-sample model evaluation.
