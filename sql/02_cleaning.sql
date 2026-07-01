-- Representative cleaning logic after loading raw staging tables.
WITH customer_dedup AS (
  SELECT *, ROW_NUMBER() OVER (PARTITION BY customer_id ORDER BY customer_id) AS rn
  FROM stg_customers
), cleaned_customer AS (
  SELECT customer_id, age,
         TRIM(age_band) AS age_band,
         INITCAP(TRIM(region)) AS region,
         INITCAP(REPLACE(TRIM(employment_status), ' ', '-')) AS employment_status,
         NULLIF(monthly_income_usd, '')::NUMERIC AS monthly_income_usd,
         credit_score::INTEGER, customer_tenure_months::INTEGER,
         INITCAP(TRIM(acquisition_channel)) AS acquisition_channel,
         COALESCE(service_tickets_12m::INTEGER, 0) AS service_tickets_12m
  FROM customer_dedup WHERE rn = 1
)
SELECT * FROM cleaned_customer;

-- Validation checks
SELECT customer_id, COUNT(*) FROM dim_customer GROUP BY customer_id HAVING COUNT(*) > 1;
SELECT COUNT(*) AS missing_income FROM dim_customer WHERE monthly_income_usd IS NULL;
SELECT COUNT(*) AS orphan_loans FROM fact_loan l LEFT JOIN dim_customer c USING(customer_id) WHERE c.customer_id IS NULL;
