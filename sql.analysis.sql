create database project2;

use project2;
select * from customers_cleaned;
select * from loans_cleaned;
select * from merchant_cleaned ;
select * from support_tickets_cleaned;

select count(*) from customers_cleaned;
select count(*) from loans_cleaned;
select count(*) from merchant_cleaned;
select count(*) from support_tickets_cleaned;
/*EDA */
--------------------
/*customer table analysis*/
---------------------
/*Total Customers
Customers by City
Customers by Credit Score Band
Customers by Income Group*/
select count(customer_id) from customers_cleaned;
select  city, count(customer_id) 
from customers_cleaned group by city ;

select Credit_Score_band, count(*) 
from customers_cleaned group by 
Credit_Score_band order by Credit_Score_band desc ;

select monthly_income_inr,  count(*) 
from customers_cleaned group by
 monthly_income_inr order by monthly_income_inr desc;
 
SELECT
YEAR(signup_date) AS year,
MONTH(signup_date) AS month,
COUNT(*) AS customers_added
FROM customers_cleaned
GROUP BY YEAR(signup_date), MONTH(signup_date)
ORDER BY year, month;

/*second table*/
-----------------------------
/*total loan amount analysis*/
------------------------------
SELECT
ROUND(SUM(loan_amount_inr),2) AS total_loan_amount
FROM loans_cleaned;

/*avg loan amount*/
select avg(loan_amount_inr) 
from loans_cleaned;

 SELECT tenure_months,
COUNT(*) AS total_loans
FROM loans_cleaned
GROUP BY tenure_months
ORDER BY tenure_months;

/*Repayment Status Distribution*/
select Repayment_status, count(*) 
from loans_cleaned group by Repayment_status;

/*10. Default Rate*/
SELECT
ROUND(
SUM(
CASE
WHEN repayment_status='Default / NPA Risk'
THEN 1
ELSE 0
END
)*100.0/COUNT(*),2
) AS default_rate
FROM loans_cleaned;

-------------------
/*Merchants table*/
-------------------
/* Total Merchants*/
select count(*) from merchant_cleaned;

/*2. Merchants by Category*/
select Category ,count(*) 
from merchant_cleaned group by Category ;

/*3. Average Commission Rate*/
select avg(commission_rate_pct) 
from merchant_cleaned group by 
commission_rate_pct order by commission_rate_pct desc;

/*4. Merchant Onboarding Trend*/
SELECT YEAR(onboarding_date) AS year,
MONTH(onboarding_date) AS month,
COUNT(*) FROM merchant_cleaned
GROUP BY YEAR(onboarding_date), MONTH(onboarding_date)
ORDER BY year, month;

show tables;
/*multi-table business insight*/
SELECT
c.city,
ROUND(SUM(l.loan_amount_inr),2) AS total_loan_amount
FROM customers_cleaned c
JOIN loans_cleaned l
ON c.customer_id = l.customer_id
GROUP BY c.city
ORDER BY total_loan_amount DESC;

SELECT
c.credit_score_band,
ROUND(SUM(l.loan_amount_inr),2) AS total_loan_amount
FROM customers_cleaned c
JOIN loans_cleaned l
ON c.customer_id = l.customer_id
GROUP BY c.credit_score_band
ORDER BY total_loan_amount DESC;

SELECT
c.monthly_income_inr,
ROUND(SUM(l.loan_amount_inr),2) AS total_loan_amount
FROM customers_cleaned c
JOIN loans_cleaned l
ON c.customer_id = l.customer_id
GROUP BY c.monthly_income_inr
ORDER BY total_loan_amount DESC;

SELECT
c.credit_score_band,
COUNT(*) AS total_loans,
SUM(
CASE
WHEN l.repayment_status = 'Default / NPA Risk'
THEN 1 ELSE 0
END
) AS default_loans
FROM customers_cleaned c
JOIN loans_cleaned l
ON c.customer_id = l.customer_id
GROUP BY c.credit_score_band;

SELECT
m.category,
ROUND(SUM(l.loan_amount_inr),2) AS total_loan_amount
FROM loans_cleaned l
JOIN merchant_cleaned m
ON l.merchant_id = m.merchant_id
GROUP BY m.category
ORDER BY total_loan_amount DESC;

SELECT
m.category,
COUNT(*) AS total_loans,
SUM(
CASE
WHEN l.repayment_status = 'Default / NPA Risk'
THEN 1 ELSE 0
END
) AS default_loans,
ROUND(
SUM(
CASE
WHEN l.repayment_status = 'Default / NPA Risk'
THEN 1 ELSE 0
END
) * 100.0 / COUNT(*),
2
) AS default_rate
FROM loans_cleaned l
JOIN merchant_cleaned m
ON l.merchant_id = m.merchant_id
GROUP BY m.category
ORDER BY default_rate DESC;












