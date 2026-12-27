# 🌙 Zippto Night Owl – Midnight Grocery Delivery Business Analysis

### End-to-End Data Analytics Project | Python | MySQL | Power BI

## 📌 Project Overview

**Zippto Night Owl** is an end-to-end data analytics project focused on evaluating the business performance of a midnight grocery delivery service.

Zippto, a 10-minute grocery delivery application, introduced midnight delivery between **12:00 AM and 4:00 AM** across four cities on **28 September 2026**.

The main objective of this project is to analyze order performance, customer behaviour, delivery efficiency, revenue, operational costs, and promotional experiment effectiveness.

The project uses Python for data cleaning and exploratory data analysis, MySQL for database management and business analysis, and Power BI for interactive dashboard development.

---

## 🎯 Business Objectives

- Analyze overall delivered order performance.
- Compare night and day delivery performance.
- Evaluate city-wise order performance.
- Calculate average order value and net revenue.
- Measure on-time delivery performance.
- Analyze contribution margin and operational costs.
- Identify night repeat customers.
- Evaluate refund performance.
- Analyze the impact of the free-delivery experiment.
- Develop interactive business intelligence dashboards.

---

## 🛠️ Tools & Technologies

| Technology | Purpose |
|---|---|
| Python | Data cleaning and exploratory data analysis |
| Pandas | Data manipulation and transformation |
| NumPy | Numerical operations |
| Matplotlib | Data visualization |
| MySQL Workbench | Database creation and SQL analysis |
| SQL | Business queries and KPI calculations |
| Power BI | Interactive dashboard development |
| DAX | Business metrics and calculations |
| Microsoft Excel | Data review and reporting |

---


## 📊 Dataset Description

The project uses multiple datasets containing business transaction, customer, operational, experiment, and cost information.

| Dataset | Description |
|---|---|
| orders.csv | Grocery order transaction details |
| customers.csv | Customer information |
| stores.csv | Store details and night-enabled status |
| riders.csv | Delivery rider information |
| experiment_assignment.csv | Customer experiment group assignments |
| cost_rider_by_hour.csv | Hourly rider operating costs |
| cost_sheet.json | Financial assumptions and operating costs |

**Business Information:**

- Analysis Period: 16 Weeks
- Business Launch Date: 28 September 2026
- Night Delivery Hours: 12:00 AM – 4:00 AM
- Cities: 4

---

## 🧹 Phase 1: Data Cleaning Using Python

Python was used to prepare raw datasets for analysis.

Major activities:

- Loaded CSV and JSON datasets using Pandas.
- Inspected dataset structure and data types.
- Checked missing values.
- Identified and handled exact duplicate records.
- Standardized inconsistent city names.
- Converted relevant timestamps into IST.
- Classified orders into night and day categories.
- Excluded test orders from business analysis.
- Prepared cleaned datasets for SQL and Power BI.

**Libraries:** Pandas, NumPy, Matplotlib.

---

## 🔍 Phase 2: Exploratory Data Analysis

Exploratory Data Analysis was performed to understand business patterns and identify important trends.

Analysis included:

- Order distribution analysis.
- City-wise order analysis.
- Customer behaviour analysis.
- Revenue and GMV analysis.
- Delivery performance analysis.
- Night versus day comparison.

---

## 🗄️ Phase 3: SQL Database Development and Business Analysis

A MySQL database named `zippto_night_owl` was created.

The database contains the following tables:

1. delivered_orders
2. refunds
3. launch_orders
4. raw_orders
5. customers
6. stores
7. riders
8. experiment_assignment
9. rider_hourly_cost

### Business Questions Analyzed

1. What is the total number of delivered orders?
2. What is the net GMV by city since launch?
3. What percentage of orders are placed at night?
4. What is the average GMV per night and day order?
5. What is the on-time delivery percentage for night and day orders?
6. What is the contribution margin per order for night and day deliveries?
7. Which city has the most negative contribution margin per night order?
8. What is the night repeat customer rate?
9. What is the refund rate for night and day orders?
10. How many exact duplicate rows were removed?
11. How many raw records contained UTC timestamps?
12. What is the impact of the free-delivery experiment?

---

## 📈 Phase 4: Power BI Dashboard Development

An interactive Power BI dashboard was developed with two report pages.

### Dashboard 1: Business Performance Overview

This dashboard provides an overview of business performance.

**Key Performance Indicators:**

| KPI | Displayed Value |
|---|---:|
| Total Orders | 317K |
| Total GMV | 179.63M |
| Net Revenue | 42.61M |
| Night Order % | 9.26% |
| Average Delivery Time | 9.44 |
| On-Time Delivery | 0.68 |

**Visualizations:**

- Night vs Day Orders.
- Orders by Hour.
- Night vs Day Order Share.
- On-Time Delivery by Order Period.
- City-wise Order Performance.

### Dashboard 2: Customer & Experiment Analysis

This dashboard focuses on customer behaviour and promotional experiment performance.

**Key Performance Indicators:**

| KPI | Displayed Value |
|---|---:|
| Total Customers | 281 |
| Night Customers | 9K |
| Night Repeat Rate | 85.72% |
| Refund Rate | 3.16% |
| Experiment Lift % | 52.72% |
| Free Delivery Assigned Users | 58 |
| Control Orders per User | 53.06% |

**Visualizations:**

- Total Customers by City.
- Average Order Value by City.
- Experiment Orders per User by Group.
- Customer behaviour analysis.
- Night repeat customer analysis.

*Note: These figures are the values displayed in the Power BI dashboard and should be validated against SQL results before being treated as final business findings.*

---

## 📷 Dashboard Screenshots

### 1. Business Performance Overview

![Business Performance Overview](Dashboard_Screenshots/Screenshot 2026-12-27 095355.png)

### 2. Customer & Experiment Analysis

![Customer and Experiment Analysis](Dashboard_Screenshots/Screenshot 2026-12-27 095418.png)

---

## 💡 Key Business Insights

The project dashboard provides visibility into several important business areas:

- Midnight orders represent 9.26% of the displayed total order volume.
- Bengaluru shows the highest displayed order volume among the four cities.
- The displayed total GMV is 179.63M.
- The displayed net revenue is 42.61M.
- The displayed night repeat rate is 85.72%.
- The displayed refund rate is 3.16%.
- The dashboard displays an experiment lift of 52.72%.

These observations provide a starting point for evaluating midnight delivery performance, customer engagement, and promotional effectiveness.

---

## 📋 Business Recommendations

Based on the analytical framework, the following recommendations can be considered:

1. Improve rider availability during midnight hours.
2. Optimize delivery operations across different cities.
3. Encourage repeat customers through targeted promotions.
4. Monitor rider, packaging, and store operating costs.
5. Investigate refund reasons to improve order accuracy.
6. Evaluate free-delivery campaigns using experiment results.
7. Monitor business KPIs regularly through Power BI dashboards.

---

## 📄 Business Report

The complete business analysis report is available in the `Business_Report` folder.

**Report File:** `Zippto_Night_Owl_Business_Report.pdf`

It includes:

- Executive Summary
- Business Problem Statement
- Project Objectives
- Dataset Description
- Data Cleaning and Preparation
- Exploratory Data Analysis
- SQL Business Analysis
- Power BI Dashboard Development
- Key Business Findings
- Business Recommendations
- Conclusion

---

## 🚀 Skills Demonstrated

Through this project, I demonstrated practical skills in:

- Data Cleaning and Data Preprocessing
- Exploratory Data Analysis (EDA)
- Python Programming
- SQL Query Writing
- MySQL Database Management
- Data Modeling
- DAX Measures
- KPI Development
- Power BI Dashboard Development
- Business Intelligence
- Customer Behaviour Analysis
- Financial Performance Analysis
- Data Visualization
- Business Reporting

---

## 🏁 Conclusion

The Zippto Night Owl project demonstrates an end-to-end data analytics workflow using Python, MySQL, and Power BI.

The project transforms raw business datasets into meaningful insights by analyzing order performance, customer behaviour, delivery efficiency, financial metrics, and promotional experiment results.

The interactive dashboards provide a structured view of business performance and help identify opportunities for improving operational efficiency, customer engagement, and financial sustainability.

---

## 👨‍💻 Author

**[KAVINKUMAR K]**

Aspiring Data Analyst

**Technical Skills:** Python | SQL | MySQL | Power BI | Excel | Data Analytics

---

⭐ If you find this project interesting, feel free to explore the repository!
