-- PostgreSQL-compatible analytical schema
CREATE TABLE dim_customer (
  customer_id VARCHAR(10) PRIMARY KEY,
  age INTEGER, age_band VARCHAR(10), region VARCHAR(40),
  employment_status VARCHAR(30), monthly_income_usd NUMERIC(12,2),
  credit_score INTEGER, customer_tenure_months INTEGER,
  acquisition_channel VARCHAR(20), service_tickets_12m INTEGER
);
CREATE TABLE fact_loan (
  loan_id VARCHAR(10) PRIMARY KEY,
  customer_id VARCHAR(10) REFERENCES dim_customer(customer_id),
  product VARCHAR(40), issue_date DATE, term_months INTEGER,
  original_amount_usd NUMERIC(14,2), interest_rate NUMERIC(8,4),
  debt_to_income_ratio NUMERIC(8,4), monthly_payment_usd NUMERIC(14,2),
  loan_status VARCHAR(20), default_flag INTEGER, late_payments INTEGER,
  outstanding_balance_usd NUMERIC(14,2), interest_income_usd NUMERIC(14,2),
  expected_loss_usd NUMERIC(14,2), servicing_cost_usd NUMERIC(14,2),
  net_profit_usd NUMERIC(14,2), churn_flag INTEGER,
  risk_score INTEGER, risk_segment VARCHAR(10)
);
CREATE TABLE fact_payment (
  payment_id VARCHAR(20) PRIMARY KEY,
  loan_id VARCHAR(10) REFERENCES fact_loan(loan_id),
  payment_date DATE, scheduled_amount_usd NUMERIC(14,2),
  paid_amount_usd NUMERIC(14,2), days_late INTEGER,
  payment_status VARCHAR(15)
);
