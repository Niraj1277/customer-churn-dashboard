    DROP TABLE IF EXISTS churn;


CREATE TABLE churn (
    customerid VARCHAR(20) PRIMARY KEY,
    gender VARCHAR(10),
    seniorcitizen INTEGER,
    country VARCHAR(50),
    state VARCHAR(50),
    city VARCHAR(50),
    zipcode VARCHAR(10),
    location VARCHAR(50),
    latitude NUMERIC,
    longitude NUMERIC,
    partner VARCHAR(5),
    dependents VARCHAR(5),
    tenure INTEGER,
    phoneservice VARCHAR(5),
    multiplelines VARCHAR(20),
    internetservice VARCHAR(20),
    onlinesecurity VARCHAR(5),
    onlinebackup VARCHAR(5),
    deviceprotection VARCHAR(5),
    techsupport VARCHAR(5),
    streamingtv VARCHAR(5),
    streamingmovies VARCHAR(5),
    contract VARCHAR(20),
    paperlessbilling VARCHAR(5),
    paymentmethod VARCHAR(50),
    monthlycharges NUMERIC(10,2),
    total_charges NUMERIC(10,2),
    churn_label VARCHAR(5),
    churn_reason VARCHAR(100)
);

-- drop table churn;

select * from churn ;


-- 1. Total Customers
SELECT COUNT(*) AS total_customers 
FROM churn;


-- 2. Churn Rate (%)
SELECT 
    COUNT(*) FILTER (WHERE churn_label = 'Yes') * 100.0 / COUNT(*) AS churn_rate
FROM churn;


-- 3. Total Churned Customers
SELECT COUNT(*) AS churned_customers
FROM churn
WHERE churn_label = 'Yes';


-- 4. Churn by Contract Type
SELECT 
    contract,
    churn_label,
    COUNT(*) AS total_customers
FROM churn
GROUP BY contract, churn_label
ORDER BY contract;


-- 5. Churn Rate by Contract
SELECT 
    contract,
    COUNT(*) FILTER (WHERE churn_label = 'Yes') * 100.0 / COUNT(*) AS churn_rate
FROM churn
GROUP BY contract;


-- 6. Churn by Payment Method
SELECT 
    payment_method,
    churn_label,
    COUNT(*) AS total_customers
FROM churn
GROUP BY payment_method, churn_label;


-- 7. Revenue Lost due to Churn
SELECT 
    SUM(total_charges) AS revenue_lost
FROM churn
WHERE churn_label = 'Yes';


-- 8. Average Monthly Charges (Churn vs Non-Churn)
SELECT 
    churn_label,
    AVG(monthly_charges) AS avg_monthly_charges
FROM churn
GROUP BY churn_label;


-- 9. Tenure Group Analysis
SELECT 
    CASE 
        WHEN tenure_months < 12 THEN '0-1 Year'
        WHEN tenure_months< 24 THEN '1-2 Years'
        ELSE '2+ Years'
    END AS tenure_group,
    COUNT(*) AS total_customers
FROM churn
GROUP BY tenure_group;


-- 10. Churn by Tenure Group
SELECT 
    CASE 
        WHEN tenure_months < 12 THEN '0-1 Year'
        WHEN tenure_months < 24 THEN '1-2 Years'
        ELSE '2+ Years'
    END AS tenure_group,
    churn_label,
    COUNT(*) AS total_customers
FROM churn
GROUP BY tenure_group, churn_label;


-- 11. Churn by Internet Service
SELECT 
    internet_service,
    churn_label,
    COUNT(*) AS total_customers
FROM churn
GROUP BY internet_service, churn_label;


-- 12. Tech Support Impact on Churn
SELECT 
    tech_support,
    churn_label,
    COUNT(*) AS total_customers
FROM churn
GROUP BY tech_support, churn_label;


-- 13. Online Security Impact on Churn
SELECT 
    online_security,
    churn_label,
    COUNT(*) AS total_customers
FROM churn
GROUP BY online_security, churn_label;


-- 14. Top Churn Reasons
SELECT 
    churn_reason,
    COUNT(*) AS total_customers
FROM churn
WHERE churn_label = 'Yes'
GROUP BY churn_reason
ORDER BY total_customers DESC
LIMIT 10;


-- 15. Top 10 High Value Customers
SELECT 
    customerid,
    total_charges,
    RANK() OVER (ORDER BY total_charges DESC) AS rank
FROM churn
LIMIT 10;


-- 16. Dashboard Summary Query
SELECT 
    contract,
    payment_method,
    internet_service,
    churn_label,
    COUNT(*) AS total_customers,
    AVG(monthly_charges) AS avg_monthly_charges,
    SUM(total_charges) AS total_revenue
FROM churn
GROUP BY contract, payment_method, internet_service, churn_label;



-- summary 
-- Customer churn is highest among month-to-month contract customers, especially within the first year of tenure.
-- Customers with higher monthly charges and fewer support services are more likely to leave, leading to significant 
-- revenue loss. Key drivers of churn include pricing, service quality, and lack of value-added services. Focusing on 
-- early retention and promoting long-term plans can help reduce churn and improve revenue stability.




	

