# Data dictionary

## `dim_customer.csv`
| Field | Meaning |
|---|---|
| customer_id | Unique fictional customer identifier |
| age / age_band | Customer age and reporting band |
| region | Standardised operating region |
| employment_status | Salaried, self-employed, contract, or unemployed |
| monthly_income_usd | Synthetic monthly income |
| credit_score | Synthetic score on a 420–820 range |
| customer_tenure_months | Relationship length |
| acquisition_channel | Branch, mobile, agent, or web |
| service_tickets_12m | Service contacts in prior 12 months |

## `fact_loan.csv`
Contains loan product, origination date, pricing, debt burden, payment behaviour, default flag, expected loss, risk-adjusted profit, churn indicator, and risk segment.

## `fact_payment.csv`
Contains scheduled and paid amounts, lateness, and payment status for each loan-month.
