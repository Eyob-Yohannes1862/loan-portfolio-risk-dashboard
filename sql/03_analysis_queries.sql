-- 1. Default and profitability by risk segment
SELECT risk_segment, COUNT(*) AS loans,
       AVG(default_flag::NUMERIC) AS default_rate,
       SUM(net_profit_usd) AS net_profit,
       AVG(churn_flag::NUMERIC) AS churn_rate
FROM fact_loan GROUP BY risk_segment ORDER BY default_rate DESC;

-- 2. Customer segments contributing most to default and churn
SELECT c.employment_status, c.age_band, COUNT(*) AS loans,
       AVG(l.default_flag::NUMERIC) AS default_rate,
       AVG(l.churn_flag::NUMERIC) AS churn_rate,
       AVG(l.net_profit_usd) AS avg_profit_per_loan
FROM fact_loan l JOIN dim_customer c USING(customer_id)
GROUP BY c.employment_status, c.age_band
HAVING COUNT(*) >= 40
ORDER BY default_rate DESC, avg_profit_per_loan ASC;

-- 3. Risk-adjusted product performance
SELECT product, COUNT(*) AS loans,
       SUM(interest_income_usd) AS interest_income,
       SUM(expected_loss_usd) AS expected_loss,
       SUM(net_profit_usd) AS net_profit,
       SUM(net_profit_usd) / NULLIF(SUM(original_amount_usd),0) AS profit_yield
FROM fact_loan GROUP BY product ORDER BY net_profit DESC;

-- 4. Regional concentration of risk
SELECT c.region, COUNT(*) AS loans,
       AVG(l.default_flag::NUMERIC) AS default_rate,
       SUM(l.expected_loss_usd) AS expected_loss
FROM fact_loan l JOIN dim_customer c USING(customer_id)
GROUP BY c.region ORDER BY default_rate DESC;
