# 🗄️ SQL Data Modeling & Analytical Engine

### Transforming Raw Data into Structured Business Intelligence

---

## 🚀 Overview

This module focuses on designing a **robust analytical database system** using SQL, transforming raw Swiggy data into a **structured, query-optimized data model**.

It goes beyond basic querying to implement:

* Data cleaning & validation
* Dimensional modeling (Star Schema)
* Fact-Dimension relationships
* Business-driven analytical queries

> The goal: Convert raw transactional data into a **reliable, insight-ready database layer**

---

## 🧠 Objectives

* Clean and validate raw dataset
* Eliminate inconsistencies and duplicates
* Build a scalable **data warehouse schema**
* Enable efficient analytical querying
* Extract **business-critical insights**

---

## 🧹 Data Cleaning & Validation

### Key Steps Performed:

* Identified null values across all columns
* Detected empty/blank records
* Removed duplicate records using:

```sql id="dup001"
ROW_NUMBER() OVER (PARTITION BY columns ORDER BY (SELECT NULL))
```

👉 **Impact:**

* Ensures **data accuracy and integrity**
* Prevents inflated metrics due to duplicates

---

## 🏗️ Data Modeling (Star Schema Design)

A **star schema** was implemented to optimize analytical queries:

### 📌 Dimension Tables:

* `dim_date` → Time-based analysis
* `dim_location` → State, City, Location
* `dim_restaurant` → Restaurant details
* `dim_category` → Food category
* `dim_dish` → Dish-level granularity

### 📌 Fact Table:

* `fact_swiggy_orders`

  * Price
  * Rating
  * Rating Count
  * Foreign keys linking all dimensions

👉 **Impact:**

* Enables **fast aggregations and joins**
* Separates business entities for clarity and scalability

---

## 🔗 Data Integration

* Populated dimension tables using DISTINCT values
* Mapped fact table using multi-table joins
* Ensured referential integrity via foreign keys

👉 **Impact:**

* Created a **fully connected analytical dataset**

---

## 📊 Core KPI Queries

* 📦 Total Orders
* 💰 Total Revenue
* 💵 Average Order Value
* ⭐ Average Rating

👉 These form the **foundation of business performance tracking**

---

## 📈 Advanced Analytical Queries

### 📅 Time-Based Analysis

* Monthly order trends
* Monthly revenue trends
* Quarterly and yearly performance
* Day-wise ordering behavior

👉 **So What?**

* Identifies **demand patterns and seasonality**
* Helps optimize **operations and staffing**

---

### 🏙 Geographic Analysis

* Top cities by orders & revenue
* Top states by performance

👉 **So What?**

* Reveals **high-revenue regions**
* Supports **market expansion strategy**

---

### 🍔 Restaurant & Category Performance

* Top restaurants by revenue
* Most ordered dishes
* Category-level performance with ratings

👉 **So What?**

* Identifies **revenue-driving partners**
* Helps optimize **platform recommendations**

---

### 💰 Customer Spending Behavior

Price segmentation using CASE logic:

* Under ₹100
* ₹100–199
* ₹200–299
* ₹300–499
* ₹500+

👉 **So What?**

* Majority orders fall in specific price bands
* Enables:

  * Pricing strategy optimization
  * Targeted promotions

---

### ⭐ Rating Distribution Analysis

* Frequency distribution of ratings

👉 **So What?**

* Helps identify **quality perception trends**
* Supports **quality control & vendor evaluation**

---

## 🔄 Query Example (Integrated Analysis)

```sql id="ex001"
SELECT c.Category, COUNT(*) AS Total_Orders, AVG(f.rating) as avg_rating
FROM fact_swiggy_orders f
JOIN dim_category c ON f.category_id = c.category_id
GROUP BY C.Category
ORDER BY Total_Orders DESC;
```

👉 Combines:

* Volume + quality → **true performance indicator**

---

## 🛠️ Technologies Used

| Component  | Tool       |
| ---------- | ---------- |
| Database   | SQL Server |
| Query Tool | SSMS       |
| Language   | SQL        |

---

## 💡 What Makes This Strong

✔ Proper **data warehouse design (Star Schema)**

✔ Clean separation of **fact and dimensions**

✔ Real-world data cleaning techniques

✔ Analytical queries aligned with **business needs**

✔ Foundation for BI tools (Power BI integration)

---

## ⚠️ Limitations & Future Improvements

* Add **window functions for ranking analysis**
* Implement **cohort/retention analysis**
* Optimize queries using indexing
* Introduce **query performance tuning**

---

## 🎯 Conclusion

This module demonstrates how raw data can be transformed into a **structured analytical engine** that:

* Ensures data quality
* Supports scalable querying
* Enables meaningful business insights

> Not just SQL queries — a **complete analytical data model**

---
