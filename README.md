# UIDAI Data Hackathon 2026

## Aadhaar Enrolment & Biometric Data Analytics using SQL

## 📌 Project Overview

This project was developed as part of the **UIDAI Data Hackathon**.
The objective of this project is to perform **large-scale data cleaning, validation, and analytical exploration** of Aadhaar enrolment and biometric datasets using **SQL-based analytics**.

The analysis focuses on understanding:

* National enrolment trends
* Age-group demographic distribution
* Geographic enrolment concentration
* State, district, and pincode-level insights
* Temporal enrolment patterns

All analysis was conducted using **structured SQL queries**, ensuring scalability and reproducibility for large public datasets.

---

## 🎯 Objectives

The primary objectives of this project are:

* Clean and standardize raw Aadhaar datasets
* Perform large-scale SQL-based analytics
* Understand demographic enrolment patterns
* Identify geographic concentration of Aadhaar activity
* Analyze time-series enrolment trends
* Produce actionable insights for digital identity governance

---

## 📊 Dataset Overview

The dataset contains Aadhaar enrolment activity across India.

Key attributes include:

* **Record Date**
* **State**
* **District**
* **Pincode**
* **Age Groups**

  * 0–5 years
  * 5–17 years
  * 18+ years

### Dataset Scale

* Total Records Processed: **1.8+ million**
* Total Enrolments Analyzed: **~69.7 million**
* States / UTs Covered: **36**
* Districts Covered: **800+**
* Unique Pincodes: **~19,700**

---

## 🧹 Data Cleaning Process (SQL Based)

The dataset required extensive cleaning and standardization before analysis.

Key cleaning steps:

### State Standardization

* Removed leading/trailing spaces using `TRIM()`
* Corrected spelling variations
* Standardized naming conventions

### District Normalization

* Removed special characters using `REGEXP_REPLACE`
* Standardized capitalization using `INITCAP()`
* Resolved district renaming issues using `CASE` logic

Examples:

* Allahabad → Prayagraj
* Orissa → Odisha
* Aurangabad → Chhatrapati Sambhajinagar

### Data Quality Checks

* Validation of **6-digit pincodes**
* Removal of **invalid district entries**
* Detection of **null or negative age-group values**

Result: **Fully cleaned and analysis-ready dataset**

---

## 🧠 Analytical Methodology

All analysis was performed using advanced SQL queries including:

* `SUM()` and `COUNT()` aggregations
* `GROUP BY` analysis
* `Common Table Expressions (CTEs)`
* `Window Functions`
* `LAG()` for growth analysis
* Date functions for time-series analytics

---

## 📈 Key Analyses

### 1️⃣ Enrolment Distribution

* Top states by enrolment
* Top districts with highest Aadhaar activity
* Top pincodes by enrolment volume

### 2️⃣ Demographic Analysis

* Age-group distribution across India
* Adult vs child enrolment share
* Demographic trends over time

### 3️⃣ Geographic Insights

* State-level enrolment patterns
* District concentration analysis
* Urban vs rural enrolment trends

### 4️⃣ Time-Series Analysis

* Daily enrolment trends
* Monthly enrolment growth
* Month-on-month growth percentage

---

## 🔍 Key Insights

Major findings from the SQL analysis:

* Aadhaar enrolment activity is **nationwide and continuous**
* **Adult enrolments dominate**, but child enrolments form a significant portion
* Enrolment volume is highly concentrated in **high population states**
* Urban districts and pincodes record significantly higher enrolment activity
* Clear **monthly and seasonal variations** exist in enrolment trends

Top contributing states include:

* Uttar Pradesh
* Maharashtra
* Madhya Pradesh
* Bihar
* Rajasthan

These states together contribute a large share of the national enrolment volume.

---

## 🔐 Privacy & Security Considerations

This project strictly follows privacy-safe data practices:

* No personally identifiable information (PII) used
* Only aggregated statistical data analyzed
* Analysis aligns with responsible data governance principles

---

## 🛠 Tools & Technologies

* SQL (PostgreSQL / Standard SQL)
* CSV Data Processing
* Analytical SQL Queries
* Data Cleaning Techniques


## 👨‍💻 Team Members

This project was developed by a **5-member team** for the UIDAI Data Hackathon.

* Hiren Vaghela
* Krish Makwana
* Dhruv Rapariya
* Deep Davara
* Harpal Parmar

---

## 🚀 Future Improvements

Possible extensions of this project:

* Interactive dashboards using Power BI or Tableau
* Automated data pipelines
* Predictive enrolment forecasting
* GIS-based geographic analysis

---

## 📌 Conclusion

This project demonstrates how **SQL-driven data analytics** can be used to process and analyze large-scale Aadhaar enrolment datasets. The analysis provides meaningful insights into demographic distribution, geographic coverage, and temporal trends of India's digital identity infrastructure.

The methodology highlights the **power of structured query analytics for governance-scale datasets**.
