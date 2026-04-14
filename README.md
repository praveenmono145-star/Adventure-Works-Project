# 📊 **Adventure Works Project**
*(MySQL | Excel | Tableau | Power BI)*

---

## 📖 Project Overview

This project is based on the Adventure Works dataset.

The dataset is used across MySQL, Excel, Tableau, and Power BI for analysis and reporting.

MySQL is used for query-based analysis, while Excel, Tableau, and Power BI are used for reporting and dashboard creation.

---

## 🎯 Business Objective

* Analyse sales, profit, customers, and orders
* Identify product and regional performance
* Perform time-based analysis (year, month, quarter)
* Build analysis using multiple tools on the same dataset

---

## 🛠️ Tools Used

* 🗄️ MySQL
* 📊 Excel
* 📈 Tableau
* 📉 Power BI

---

## ⚙️ Project Requirements & Implementation

### 🔄 Data Preparation

* Combined FactInternetSales and Fact_Internet_Sales_New using UNION
* Created a unified dataset

### 🔗 Product Lookup

* Retrieved product name from product table
* Mapped into sales data

### 👤 Customer & Pricing

* Created customer full name
* Retrieved unit price from product table
* Joined customer and product data

### 📅 Date Transformations

* Year
* Month Number
* Month Name
* Quarter
* Year-Month
* Weekday Number & Name
* Financial Month
* Financial Quarter

### 💰 Calculations

* Sales = Unit Price × Quantity × (1 − Discount)
* Production Cost = Unit Cost × Quantity
* Profit = Sales − Total Product Cost

### 📊 Analysis

* Month vs Sales
* Year-wise sales
* Month-wise trends
* Quarter-wise analysis
* KPI analysis (Product, Customer, Region)

---

## 🗄️ MySQL Work

* Created dimension and fact tables
* Loaded data using LOAD DATA
* Performed joins across tables
* Wrote queries for lookups and calculations
* Built queries for KPI and trend analysis

---

## 📊 Excel Work

**Title:** Adventure Works Sales Performance

* Year-wise Sales Performance
* Monthly Sales Performance
* Top 5 Regional Profit Performance
* Sales vs Production Cost
* Top Product Sales

---

## 📈 Tableau Work

### Page 1

**Title:** Adventure Works Business Performance Dashboard

* Year-wise Performance
* Monthly Performance
* Quarter-wise Distribution
* Sales vs Production Cost
* Regional Performance
* Product Category Sales
* Used parameter to switch between Sales and Profit analysis

### Page 2

**Title:** Regional Operations & Financial Overview

* Country-wise profit map
* Sales territory analysis
* Year-Wise sales performance table

---

## 📉 Power BI Work

### Page 1

**Title:** Adventure Works Business Performance Dashboard

* Year-wise performance
* Regional performance
* Monthly trends
* Product-level insights
* Quarterly distribution
* Sales vs Production Cost
* Used parameter to switch between Sales, Profit, Customers, Orders, and Profit Margin analysis

### Page 2

**Title:** Global Performance Analysis

* Regional performance
* Country-wise performance
* Region-wise performance
* Used parameter to switch between Sales, Profit, Customers, Orders, and Profit Margin analysis

### Page 3

**Title:** Financial & Customer Performance

* Customer-level insights
* Monthly financial performance
* Quarter-based filtering

---

##  📈 Key Analysis Covered

* Sales analysis
* Profit calculation
* Customer analysis
* Product performance
* Regional performance
* Time-based analysis

---

##  🔍 Key Insights

* 2013 shows the highest sales compared to other years
* December records the highest monthly sales
* Q4 shows the highest sales among all quarters
* December is the peak performing period
* Bikes category dominates sales
* The dataset is analysed separately in MySQL, Excel, Tableau, and Power BI

---

## 🚀 Conclusion

This project shows how one dataset can be analysed using different tools for both query-based analysis and reporting.

---

## 👤 Author

**Praveen S**                                                                                                                                                       
Aspiring Data Analyst

📧 Email: praveenmono145@gmail.com                                                                                                                                                                                                                                   
🔗 LinkedIn: https://www.linkedin.com/in/praveenmono26/
