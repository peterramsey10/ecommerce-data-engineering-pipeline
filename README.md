--------------------------------------
End-to-End SQL Data Pipeline

Python • PostgreSQL • SQL • Power BI
--------------------------------------
Overview: 

An end-to-end Data Engineering project built using PostgreSQL, Python, SQL, and Power BI.

The project simulates a real-world ETL pipeline by ingesting raw CSV files, cleaning and validating the data, building a dimensional data warehouse using a Star Schema, and visualizing business insights with Power BI.

This project demonstrates core Data Engineering concepts including:

- ETL Pipelines
- PostgreSQL
- Data Cleaning
- Window Functions
- Star Schema Design
- Fact & Dimension Tables
- SQL Analytics
- Power BI Dashboards

Architecture Diagram:

              CSV Files
                  │
                  ▼
        Python ETL Pipeline
                  │
                  ▼
         PostgreSQL Staging
                  │
                  ▼
          Data Cleaning Layer
                  │
                  ▼
        Star Schema Warehouse
                  │
                  ▼
             Power BI


Technologies Used :

| Tool       | Purpose         |
| ---------- | --------------- |
| PostgreSQL | Database        |
| SQL        | ETL & Analytics |
| Python     | Data Loading    |
| Pandas     | CSV Processing  |
| Power BI   | Dashboard       |
| Git        | Version Control |
| GitHub     | Portfolio       |


Explain the ETL Pipelines:

Extract

↓

CSV Files

↓

Transform

↓

Cleaning
Duplicate Removal
Missing Values
Validation

↓

Load

↓

Data Warehouse

Data Warehouse Design:

Star Schema.

                  dim_customers
                         │
                         │
dim_products ---- fact_sales ---- dim_dates


