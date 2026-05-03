#  Microsoft Fabric + Power BI Analytics System

### From Raw Data to Business Decisions (End-to-End Implementation)

---

## 🚀 Overview

This module represents the **core analytics backbone** of the Swiggy Sales Intelligence Project — combining **Microsoft Fabric (data engineering)** with **Power BI (business intelligence)** to deliver a **fully automated, insight-driven system**.

It is designed not just to visualize data, but to answer:

> **What is happening → Why it is happening → What should be done next**

---

## 🧠 Business Objectives

This system enables decision-makers to:

* Monitor **sales performance trends**
* Identify **high-performing regions and restaurants**
* Understand **customer behavior and preferences**
* Detect **growth opportunities and risks**
* Make **data-backed strategic decisions**

---

## 🏗️ End-to-End Architecture

```text id="arch001"
Raw Data → Lakehouse → Data Pipeline → Warehouse → Power BI → Business Decisions
```

---

## 🔹 1. Data Engineering Layer (Microsoft Fabric)

### Workspace & OneLake
![Workspace](/Images/fabric_workspace.png)

* Created a dedicated **Fabric Workspace**
* Used **OneLake** for centralized storage
* Unified all assets (Lakehouse, Warehouse, Pipelines)

👉 **Impact:**
Eliminates data silos and ensures a **single source of truth**

---

### Data Ingestion (Lakehouse)
![Workspace](/Images/lakehouse_dataview.png)

* Loaded raw Swiggy dataset into **Lakehouse**
* Managed structured and semi-structured data

👉 **Impact:**
Efficient handling of raw data at scale

---

### Data Pipeline (Automation)
![Workspace](/Images/fabric_pipeline.png)

* Built pipelines to move and transform data
* Automated flow: **Lakehouse → Warehouse**
* Enabled scheduled execution

👉 **Impact:**
Removes manual work and ensures **continuous data updates**

---

### Data Warehouse (Structured Analytics Layer)
![Workspace](/Images/model_view.png)

* Designed **Star Schema**

  * Fact Table: Orders
  * Dimension Tables: Location, Category, Restaurant

👉 **Impact:**
Optimized for fast querying and analytics

---

### SQL Endpoint (Validation)
![Workspace](/Images/fabric_dw_queries.png)

* Executed queries for:

  * Data validation
  * Consistency checks
  * Analytical readiness

👉 **Impact:**
Ensures **reliable, clean, query-ready data**

---

## 📊 2. Business Intelligence Layer (Power BI)
![Workspace](/Images/fabric_dashboard.png)

* Connected Power BI directly to Fabric Warehouse (Live Connection)
* Built a **semantic model based on star schema**
* Designed interactive dashboards with filters and drill-downs

---

## 📈 Dashboard Overview (Key Metrics)
![Workspace](/Images/dashboard.png)

Based on the dashboard:

* 💰 **Total Sales:** ₹53.01M
* 📦 **Total Orders:** 197K
* 💵 **Average Order Value:** ₹268.51
* ⭐ **Average Rating:** 4.34
* 🗳 **Total Ratings:** 6M

👉 These metrics provide a **high-level performance snapshot** of the business.

---

## 📊 Key Insights & Business Interpretation

### 📅 Stable Monthly Sales (₹6.3M–₹6.8M Range)

👉 **So What?**

* Business is **stable but not rapidly growing**
* Indicates a **maturity/plateau phase**
* Requires:

  * Growth strategies (offers, expansion)
  * Customer acquisition initiatives

---

### 📆 Consistent Weekly Demand

* Sales are strong across all days with slight weekend peaks

👉 **So What?**

* Demand is **uniform, not seasonal**
* Operations must be **consistently optimized daily**
* Staffing and logistics should not be weekend-focused only

---

### 🥗 Veg Dominates (60.74%)

👉 **So What?**

* Customer base is **veg-heavy**, contrary to common assumptions
* Opportunity to:

  * Promote veg-focused campaigns
  * Improve recommendation systems

---

### 🏙 Revenue Concentration by Region

* Karnataka leads significantly (~₹5.5M)
* Followed by Uttar Pradesh (~₹3.1M)

👉 **So What?**

* Revenue is **geographically concentrated**
* Strategy:

  * Expand in similar high-performing regions
  * Investigate underperforming markets

---

### 🍔 Restaurant Contribution Imbalance

* Top brands (KFC, McDonald’s) dominate revenue

👉 **So What?**

* High **dependency on few partners**
* Risk mitigation:

  * Diversify restaurant portfolio
  * Promote mid-tier vendors

---

## 🔄 Automation & Real-Time Reporting

* Pipelines continuously update warehouse
* Power BI dashboards auto-refresh
* No manual data handling required

👉 **Impact:**
Enables **real-time, decision-ready insights**

---

## 🛠️ Tech Stack

| Layer         | Tool             |
| ------------- | ---------------- |
| Data Platform | Microsoft Fabric |
| Storage       | OneLake          |
| Processing    | Data Pipelines   |
| Modeling      | SQL Warehouse    |
| BI            | Power BI         |

---

## 💡 What Makes This System Strong

✔ End-to-end pipeline (Data → Insights → Decisions)
✔ Integration of **engineering + analytics + visualization**
✔ Built on **modern cloud data architecture**
✔ Focus on **actionable insights, not just dashboards**

---

## 📌 Future Enhancements

* 📉 Sales Forecasting (Time Series Models)
* 👥 Customer Segmentation (Clustering)
* ⚠️ Anomaly Detection
* 🔄 Real-time streaming integration
* 📊 Advanced analytics (cohort, retention analysis)

---

## 🎯 Conclusion

This system demonstrates how raw transactional data can be transformed into a **fully automated analytics solution** that:

* Tracks business performance
* Explains underlying patterns
* Supports strategic decision-making

> Not just a dashboard — a **decision intelligence system**.

---
