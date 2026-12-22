# Consumer Lending Risk & Customer Experience Analytics

### End-to-End Data Analytics Project | Python • MySQL • Power BI

## 📌 Project Overview

This project presents an end-to-end analysis of consumer lending data using Python, MySQL, and Power BI.

The objective is to analyze customer behavior, loan performance, repayment patterns, merchant contributions, and credit risk to generate meaningful business insights.

The project integrates four related datasets and demonstrates the complete data analytics workflow, from raw data cleaning to interactive dashboard development.

---

## 🎯 Business Objectives

- Analyze customer distribution across cities and income groups.
- Evaluate loan performance and repayment behavior.
- Identify customer segments associated with loan defaults.
- Analyze merchant category performance.
- Understand credit risk across different merchant categories.
- Develop an interactive Power BI dashboard for business monitoring.

---

## 🛠️ Tools & Technologies

| Tool | Purpose |
|------|---------|
| Python | Data Cleaning & Preprocessing |
| Pandas | Data Transformation & Validation |
| MySQL | Exploratory Data Analysis & Business Queries |
| Power BI | Data Modeling & Dashboard Development |
| Jupyter Notebook | Python Data Cleaning Workflow |
| Git & GitHub | Version Control & Project Documentation |

---

## 📂 Dataset Description

The project consists of four interconnected datasets.

### 1. Customers Dataset
Contains customer information including:
- Customer ID
- City
- Monthly Income
- Credit Score Band
- Signup Date

### 2. Loan Transactions Dataset
Contains 1,500 loan transactions including:
- Transaction ID
- Customer ID
- Merchant ID
- Loan Amount
- Loan Tenure
- Repayment Status
- Days Past Due
- Refund Status

### 3. Merchant Dataset
Contains information about 25 merchants:
- Merchant ID
- Merchant Name
- Category
- Commission Rate
- Onboarding Date

### 4. Support Tickets Dataset
Contains customer support information:
- Ticket ID
- Customer ID
- Support Channel
- Resolution Time
- CSAT Score
- Ticket Description

---

## 🔄 Project Workflow

### Step 1: Data Cleaning Using Python

- Imported four CSV datasets.
- Identified and handled missing values.
- Removed duplicate records.
- Standardized date formats.
- Validated data types.
- Exported cleaned datasets for further analysis.

### Step 2: SQL Analysis Using MySQL

- Imported cleaned CSV files into MySQL.
- Validated record counts.
- Performed customer and loan analysis.
- Used SQL JOINs to combine related tables.
- Calculated loan performance and default metrics.
- Analyzed merchant performance and credit risk.

### Step 3: Data Modeling in Power BI

Created relationships between four tables.

**Fact Tables:**
- loans_cleaned
- support_tickets_cleaned

**Dimension Tables:**
- customers_cleaned
- merchant_cleaned

Relationships:

- customers_cleaned → loans_cleaned
- merchant_cleaned → loans_cleaned
- customers_cleaned → support_tickets_cleaned

### Step 4: Power BI Dashboard

Developed an interactive dashboard featuring key performance indicators, visualizations, and filters.

---

## 📊 Dashboard KPIs

| KPI | Result |
|-----|--------|
| Total Customers | 300 |
| Total Loan Amount | ₹72.91 Lakh |
| Average Loan Amount | ₹4,860.35 |
| Default Rate | 8.93% |

---

## 📈 Dashboard Visualizations

The dashboard includes:

1. Loan Amount by City
2. Credit Score Distribution
3. Loan Amount by Merchant Category
4. Repayment Status Distribution

### Interactive Filters

- City
- Credit Score Band
- Merchant Category

---

## 💡 Key Business Insights

### Customer Analysis

- The dataset contains 300 customers.
- Mumbai has the highest customer count with 80 customers.
- Delhi NCR ranks second with 70 customers.
- Prime customers represent the largest credit score segment with 129 customers.
- The ₹40,000 monthly income group has the highest customer count.

### Loan Performance Analysis

- The average loan amount is approximately ₹4,860.
- Six-month loan tenure is the most common with 544 transactions.
- A total of 749 loans were classified as Paid On-Time.
- The overall default rate is 8.93%.

### City-Wise Loan Analysis

- Mumbai generated the highest loan amount at approximately ₹18.40 lakh.
- Delhi NCR contributed approximately ₹15.47 lakh.
- Bengaluru contributed approximately ₹14.74 lakh.

### Credit Risk Analysis

- Prime customers contributed the highest total loan amount.
- Home & Living recorded the highest category-wise default rate at 10.95%.
- Electronics recorded a default rate of 10.65%.
- Travel & Bookings recorded the lowest category-wise default rate at 7.04%.

### Merchant Performance

- Travel & Bookings generated the highest loan amount.
- Health & Wellness ranked second.
- Electronics generated the lowest loan amount among merchant categories.

---


## 📷 Power BI Dashboard Preview

![Power BI Dashboard](https://1drv.ms/i/c/f665996bc022e25b/IQCFW7hEm8AfQp1Kr2gtYhxWAePyKdgAh4dSJ3ziDghu3XQ?e=cWppNQ)
---

## 📁 Project Structure

```text
consumer-lending-risk-analytics/
│
├── README.md
│
├── consumer_lending_analytics.ipynb
│
├── customers_cleaned.csv
├── loans_cleaned.csv
├── merchant_cleaned.csv
├── support_tickets_cleaned.csv
│
├── analysis_queries.sql
│
├── Consumer_Lending_Dashboard.pbix
│
└── dashboard_screenshot.png
```

---

## 🚀 Skills Demonstrated

- Data Cleaning & Preprocessing
- Data Quality Validation
- Exploratory Data Analysis
- SQL Joins & Aggregations
- Relational Data Modeling
- DAX Measures
- KPI Development
- Business Intelligence
- Interactive Dashboard Development
- Business Insights & Reporting
- Git & GitHub

---

## 📌 Business Recommendations

Based on the analysis:

1. Monitor merchant categories with higher default rates, especially Home & Living and Electronics.
2. Investigate repayment patterns across different credit score segments.
3. Evaluate opportunities in high-volume markets such as Mumbai and Delhi NCR.
4. Monitor overdue loans to support early risk identification.
5. Track loan performance and customer segments through interactive dashboards.

---

## 🏁 Conclusion

This project demonstrates an end-to-end data analytics workflow using Python, MySQL, and Power BI.

By combining multiple datasets, performing SQL analysis, and developing an interactive dashboard, the project identifies customer trends, loan performance patterns, merchant contributions, and credit risk indicators.

The analysis demonstrates practical skills in data preparation, SQL querying, data modeling, business intelligence, and data-driven decision-making.

---

## 👨‍💻 Author

**Afsana**

Aspiring Data Analyst

**Skills:** Python | SQL | Power BI | Excel | Data Analytics