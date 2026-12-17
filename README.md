# 🏥 Hospital Analytics Dashboard

An end-to-end data analytics project using **SQL Server and Power BI** to clean, transform, analyze, and visualize hospital admission data through an interactive five-page dashboard.

 📌 Project Overview

The Hospital Analytics project focuses on analyzing hospital admission records to explore patient demographics, hospital performance, financial billing patterns, and healthcare-related information.

The project follows a structured **Bronze → Silver → Gold data architecture**, using SQL Server for data preparation and Power BI for interactive visualization.

The final cleaned dataset contains **54,966 admission records**.

🎯 Project Objectives

- Analyze patient demographics and admission patterns.
- Compare admission records across hospitals.
- Explore billing amounts by hospital, insurance provider, and admission type.
- Examine medical conditions, doctors, medications, and test results.
- Build an interactive dashboard to communicate analytical findings.

## 🛠️ Tools & Technologies

- **SQL Server** – Data storage, cleaning, transformation, and analysis.
- **Power BI** – Interactive dashboards and data visualization.
- **DAX** – Measures and calculated metrics.
- **Power Query** – Data connectivity and preparation.

## 🏗️ Data Architecture

The project follows a Medallion-style architecture:

| Layer | Description |
|---|---|
| Bronze | Stores the original raw healthcare dataset. |
| Silver | Contains cleaned and standardized data. |
| Gold | Contains analysis-ready views for Power BI. |

### Data Flow

`Raw Dataset → Bronze → Silver → Gold → Power BI`

## 🧹 Data Cleaning & Transformation

Data preparation was performed using SQL Server.

Key operations included:

- Identifying and removing duplicate records.
- Standardizing patient names and hospital names.
- Handling negative billing amounts according to the project's cleaning assumption.
- Converting admission and discharge dates into DATE format.
- Converting billing amounts into DECIMAL format.
- Calculating duration of stay.
- Validating cleaned data.

**Final cleaned records: 54,966**

## 📊 Power BI Dashboard

The dashboard consists of five interactive pages.

### 1. Hospital Command Centre
- Total admission records.
- Total billing amount.
- Average length of stay.
- Hospitals covered.
- Admission trends and medical-condition analysis.

### 2. Patient Analytics
- Patient age distribution.
- Gender distribution.
- Blood group distribution.
- Test results distribution.

### 3. Hospital Analytics
- Admissions by hospital.
- Admission types by hospital.
- Average length of stay by hospital.
- Top hospitals by billing amount.

### 4. Financial Analytics
- Billing amount by hospital.
- Billing by insurance provider.
- Average billing by medical condition.
- Billing amount by admission type.

### 5. Healthcare Analytics
- Admissions by medical condition.
- Top doctors by admission records.
- Medication distribution.
- Test results distribution.

## 📁 Project Structure

```text
Hospital_Analytics_Project/
│
├── PowerBI/
│   └── Hospital_Analytics_Dashboard.pbix
│
├── SQL/
│   ├── Bronze/
│   ├── Silver/
│   └── Gold/
│
├── Dashboard_Screenshots/
│   ├── 01_Overview.png
│   ├── 02_Patient_Analytics.png
│   ├── 03_Hospital_Analytics.png
│   ├── 04_Financial_Analytics.png
│   └── 05_Healthcare_Analytics.png
│
└── README.md
```

### 📸 Dashboard Preview

### 1. Hospital Command Centre
![Overview](Dashboard_Screenshots/OverView.png)

### 2. Patient Analytics
![Patient Analytics](Dashboard_Screenshots/Patient_Analysis.png)

### 3. Hospital Analytics
![Hospital Analytics](Dashboard_Screenshots/hospital_analysis.png)

### 4. Financial Analytics
![Financial Analytics](Dashboard_Screenshots/Financial%20Analysis.png)

### 5. Healthcare Analytics
![Healthcare Analytics](Dashboard_Screenshots/Healthcare%20Analysis.png)
## 📈 Key Analytical Areas

The dashboard enables exploration of:

- Admission patterns across medical conditions and hospitals.
- Patient demographic distributions.
- Hospital-level admission and billing comparisons.
- Recorded billing patterns across insurance providers.
- Healthcare activity across doctors and medications.

## ⚠️ Data Considerations

- Each record represents an admission record, not necessarily a unique patient.
- The dataset does not contain a reliable unique patient identifier.
- Billing amounts represent recorded billing, not hospital profit.
- Distinct room numbers represent recorded rooms, not actual hospital capacity.
- Medication distribution does not measure medication effectiveness.
- The dashboard analyzes a static dataset rather than live hospital operations.

## 🚀 Skills Demonstrated

- SQL data cleaning and transformation.
- Data modeling and analytical view creation.
- DAX measures.
- Power BI dashboard development.
- Data visualization.
- Analytical thinking and data interpretation.

---

**Project:** Hospital Analytics Dashboard  
**Tools:** SQL Server | Power BI | DAX  
**Final Dataset:** 54,966 Admission Records