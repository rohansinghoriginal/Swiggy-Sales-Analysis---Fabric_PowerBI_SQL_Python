# 🍔 Swiggy Sales Intelligence Platform

### End-to-End Data Analytics Project (Fabric + SQL + Python + Power BI)

---

## 🚀 Project Overview

This project is a **complete end-to-end data analytics pipeline** designed to analyze Swiggy food delivery data and transform raw transactional records into **actionable business insights**.

Unlike typical dashboard projects, this solution integrates:

* **Data Engineering (Microsoft Fabric)**
* **Data Modeling & Querying (SQL)**
* **Exploratory & Analytical Processing (Python)**
* **Business Intelligence & Visualization (Power BI)**

The goal is simple:

> Convert raw data into insights that can directly influence **business decisions, operations, and strategy**.

---

## 🧠 Problem Statement

Food delivery platforms generate massive amounts of data — but raw data alone is useless.

This project answers key business questions:

* What drives **sales growth over time**?
* Which **cities and regions** generate maximum revenue?
* What are the **customer food preferences**?
* How does **pricing, rating, and behavior** affect performance?
* Where should the business **optimize operations and marketing**?

---

## 🏗️ Architecture & Workflow

### 🔹 1. Data Engineering Layer (Microsoft Fabric)

* Created a dedicated **Workspace**
* Centralized storage using **OneLake**
* Ingested raw data into a **Lakehouse**
* Built a structured **Warehouse** using Data Pipelines
* Enabled **SQL Endpoint** for validation

👉 Result: Scalable and unified data infrastructure

---

### 🔹 2. Data Modeling (SQL)

* Transformed raw dataset into **Star Schema**

  * Fact Table: Orders
  * Dimension Tables: Location, Restaurant, Category
* Performed:

  * Data cleaning (nulls, types, inconsistencies)
  * Table normalization
  * Complex joins for unified dataset

#### 📊 Key SQL Analysis:

* Customer segmentation (price buckets using CASE)
* KPI extraction:

  * Total Revenue
  * Total Orders
  * Average Order Value
  * Ratings Analysis
* High-performing dish identification based on ratings

👉 Result: Clean, structured, analytics-ready dataset

---

### 🔹 3. Data Analysis (Python)

Performed exploratory and statistical analysis using:

* Pandas
* NumPy
* Matplotlib
* Seaborn

#### 📈 Key Insights Generated:

**Time-Based Analysis**

* Daily, Weekly, Monthly sales trends
* Identification of peak demand periods

**Customer Behavior**

* Veg vs Non-Veg preference analysis
* Ordering patterns across time

**Geographical Insights**

* Top-performing cities
* State-wise revenue contribution

👉 Result: Pattern discovery and behavioral understanding

---

### 🔹 4. Business Intelligence (Power BI)

* Connected directly to Fabric Warehouse (Live Connection)
* Built **interactive dashboards**
* Designed using **Star Schema relationships**

#### Key Features:

* Dynamic filtering & slicing
* Time intelligence (YTD, YoY)
* KPI tracking dashboards
* Automated refresh via Fabric pipelines

👉 Result: Real-time, decision-ready dashboards

---

## 📊 Key Business Insights

* 📅 **Weekend sales peak significantly**, indicating higher demand → Opportunity for dynamic pricing & staffing
* 🏙 **Top cities drive disproportionate revenue**, suggesting focused expansion strategy
* 🥗 **Food preference patterns vary by region**, enabling targeted marketing campaigns
* ⭐ **Higher-rated items consistently perform better**, reinforcing quality-driven growth

---

## 🔗 End-to-End Data Flow

```
Raw Data → Lakehouse → Warehouse → SQL Modeling → Python Analysis → Power BI Dashboard → Business Insights
```

---

## 🛠️ Tech Stack

| Layer            | Tools                     |
| ---------------- | ------------------------- |
| Data Engineering | Microsoft Fabric, OneLake |
| Data Storage     | Lakehouse, Data Warehouse |
| Querying         | SQL (SSMS)                |
| Analysis         | Python (Pandas, NumPy)    |
| Visualization    | Power BI                  |
| Automation       | Fabric Data Pipelines     |

---

## 💡 What Makes This Project Different?

This is not just a dashboard project.

✔ End-to-end pipeline (Data → Insight)
✔ Combines **Engineering + Analytics + BI**
✔ Uses **modern data stack (Fabric ecosystem)**
✔ Focuses on **business decision-making, not just visuals**

---

## 📌 Future Enhancements

* 📉 Sales Forecasting using Machine Learning
* 👥 Customer Segmentation (Clustering)
* ⚠️ Anomaly Detection in orders
* 🔄 Real-time data pipeline integration
* 📊 Advanced SQL analytics (window functions, cohort analysis)

---

## 🎯 Conclusion

This project demonstrates the ability to:

* Build scalable data pipelines
* Perform structured data modeling
* Extract meaningful insights using analytics
* Deliver business-ready dashboards

> From raw data to decision intelligence — this project showcases the complete data analytics lifecycle.

---

## 📬 Let's Connect

If you're interested in data analytics, AI, or building scalable data systems, feel free to connect or collaborate!

---
