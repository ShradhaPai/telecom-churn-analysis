-- How many customers are we losing?
SELECT COUNT(*) AS customers,
		SUM(churn_flag) AS customers_left,
		ROUND(100.0 * AVG(churn_flag), 1) AS churn_rate
FROM accounts;

-- Which contract type loses the most?
SELECT contract,
 COUNT(*) AS customers,
 ROUND(100.0 * AVG(churn_flag), 1) AS churn_rate
FROM accounts
GROUP BY contract
ORDER BY churn_rate DESC;

-- Do newer customers leave more often?
SELECT tenure_group,
 COUNT(*) AS customers,
 ROUND(100.0 * AVG(churn_flag), 1) AS churn_rate
FROM accounts
GROUP BY tenure_group
ORDER BY tenure_group;

-- Does payment method matter?
SELECT payment_method,
 COUNT(*) AS customers,
 ROUND(100.0 * AVG(churn_flag), 1) AS churn_rate
FROM accounts
GROUP BY payment_method
ORDER BY churn_rate DESC;

-- Do customers with tech support stay longer?
SELECT s.internet_service,
 s.tech_support,
 COUNT(*) AS customers,
 ROUND(100.0 * AVG(a.churn_flag), 1) AS churn_rate
FROM accounts AS a
JOIN services AS s ON a.customer_id = s.customer_id
WHERE s.internet_service <> 'No'
GROUP BY s.internet_service, s.tech_support
ORDER BY churn_rate DESC;

-- Are senior citizens more likely to leave?
SELECT c.senior_citizen,
 COUNT(*) AS customers,
 ROUND(100.0 * AVG(a.churn_flag), 1) AS churn_rate
FROM accounts AS a
JOIN customers AS c ON a.customer_id = c.customer_id
GROUP BY c.senior_citizen;

-- How much monthly billing is lost?
SELECT ROUND(SUM(monthly_charges), 0) AS total_monthly_bill,
 ROUND(SUM(CASE WHEN churn_flag = 1
 THEN monthly_charges ELSE 0 END), 0) AS monthly_bill_lost
FROM accounts;

-- Which group is most at risk?
WITH segments AS (
 SELECT contract,
 tenure_group,
 COUNT(*) AS customers,
 ROUND(100.0 * AVG(churn_flag), 1) AS churn_rate
 FROM accounts
 GROUP BY contract, tenure_group
 HAVING COUNT(*) >= 100
)

-- Which group is most at risk?
SELECT RANK() OVER (ORDER BY churn_rate DESC) AS risk_rank,
 contract, tenure_group, customers, churn_rate
FROM segments
ORDER BY risk_rank
LIMIT 5;

-- 









