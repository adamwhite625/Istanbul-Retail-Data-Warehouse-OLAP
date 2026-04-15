# Istanbul Customer Shopping Data Warehouse & OLAP Analysis

An industrial-grade, end-to-end Business Intelligence system designed to analyze customer shopping behavior in Istanbul’s major malls. This project integrates the full Microsoft BI stack (SSIS, SSAS, SSRS) with modern Data Mining techniques (XGBoost, Random Forest) to provide actionable insights into retail trends.

## Project Demo Gallery

### 1. Star Schema Architecture

The core Data Warehouse is designed using a Star Schema, optimizing query performance for multi-dimensional analysis.
![Star Schema](assets/star_schema.png)

### 2. ETL Process (SSIS)

Data is cleaned and transformed from raw CSV sources into the SQL Server Data Warehouse using robust SSIS packages.
![SSIS ETL](assets/ssis.png)

### 3. Power BI Dashboard

Comprehensive reporting using Power BI, providing deep insights into revenue distribution across different shopping malls and categories.
![Power BI Report](assets/bao_bieu_powerbi.png)

### 4. Looker Studio Visualization

Web-based analytical dashboards created with Looker Studio for multi-dimensional data exploration and trend analysis.
![Looker Studio Report](assets/bao_bieu_gglooker.png)

---

## Table of Contents

- [Features](#features)
- [Architecture](#architecture)
- [Project Structure](#project-structure)
- [Prerequisites](#prerequisites)
- [Installation and Setup](#installation-and-setup)
- [Usage Guide](#usage-guide)
- [Data Mining Methodology](#data-mining-methodology)

## 1. Features

- **End-to-End BI Pipeline**: From raw CSV data to interactive dashboards.
- **Star Schema Design**: Robust DW architecture with 1 Fact table and 5 Dimension tables.
- **Multi-Dimensional Analysis**: Specialized OLAP cubes for deep-dive data exploration.
- **Predictive Analytics**: Machine learning integration for pattern recognition.
- **Cross-Platform Visualization**: Support for Power BI, Looker Studio, and Excel Pivot.

## 2. Architecture

### Backend (SQL Server & SSAS)

- **Data Warehouse**: SQL Server 2012+ hosting the star schema.
- **ETL**: SQL Server Integration Services (SSIS) for automated data loading.
- **Analytics**: SQL Server Analysis Services (SSAS) for multi-dimensional modeling.

### Tech Stack

- **Databases**: MS SQL Server, SSAS.
- **ETL/BI**: SSIS, SSRS, Power BI.
- **Data Mining**: Python (XGBoost, Random Forest, Scikit-learn).
- **Visualization**: Power BI, Looker Studio, Excel.

## 3. Project Structure

```text
olap_repo/
├── assets/                 # Project diagrams and dashboard screenshots
├── Data/                   # Raw source data (customer_shopping_data.csv)
├── PivotExcel/             # Excel reports connected to OLAP cubes
├── SSAS/                   # SQL Server Analysis Services project (Cube & Dimensions)
├── SSIS/                   # SQL Server Integration Services project (ETL packages)
├── SSRS/                   # SQL Server Reporting Services files
├── Warehouse_Database/     # SQL scripts and DB backup files
├── FinalProject.docx       # Complete project documentation
└── README.md               # You are here
```

## 4. Prerequisites

- **Microsoft SQL Server** (2012 or later).
- **SQL Server Data Tools (SSDT)** / Visual Studio with BI extensions.
- **Analysis Services** & **Integration Services** installed on your SQL instance.
- **Python 3.x** environment for Data Mining execution.

## 5. Installation and Setup

### Step 1: Database Setup

1. Attach or restore the `ShoppingDW4` database from `Warehouse_Database/`.
2. Ensure the SQL Server instance is running.

### Step 2: ETL Deployment

1. Open the SSIS project in Visual Studio.
2. Update the `Flat File Source` path to point to `Data/customer_shopping_data.csv`.
3. Run the `Package.dtsx` to populate the Data Warehouse.

### Step 3: SSAS Cube Deployment

1. Open the SSAS project.
2. Set the Data Source connection to your local `ShoppingDW4`.
3. Deploy and Process the `Shopping DW4` cube.

## 6. Usage Guide

### Browsing the Cube

- Use Visual Studio or **SQL Server Management Studio (SSMS)** to browse the deployed cube.
- Drag and drop Measures (e.g., `DoanhThu`) and Dimensions (e.g., `DimMall`) to analyze data.

### Running MDX Queries

A collection of pre-defined MDX queries is available in `SSAS/MDXQuery.mdx`. You can execute these in SSMS for specific business insights.

## Data Mining Methodology

The project leverages advanced classification algorithms to transform descriptive warehouse data into predictive insights:

- **XGBoost & Random Forest**: These models are used to predict product categories based on shopper demographics (age, gender) and transactional context.
- **Feature Engineering**: Demographics and historical spending patterns are used to classify customers into shopping segments.
- **Integration**: The models demonstrate how historical Data Warehouse data can serve as training sets for machine learning at scale.
