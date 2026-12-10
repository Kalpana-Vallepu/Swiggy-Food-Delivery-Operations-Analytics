<h1><img src="./Swiggy_Project_logos/Swiggy_README_Logo.png" alt="Swiggy logo" width="36" valign="middle"> Swiggy Food Delivery &amp; Operations Analytics</h1>

**End-to-End Data Analytics Project | Python (EDA) · MySQL · Excel · Power BI**

## 📌 Project Overview

This complete end-to-end data analytics portfolio project explores Swiggy menu listings, restaurant coverage, food categories, and listed prices. It also uses **30,000 simulated orders from 2015 to 2025** to demonstrate how to analyse order trends, delivered sales, cancellations, and delivery times.

The project combines Python, MySQL, Excel, and Power BI to turn the data into an Excel dashboard and six interactive Power BI report pages. **All order, sales, and delivery results come from simulated data.**

## 🎯 Project Objectives

- Analyse menu coverage across cities and restaurant names.
- Identify the leading food categories by menu listings.
- Compare median listed prices across cities.
- Track simulated orders and delivered sales by year.
- Measure simulated cancellation rates and average delivery times.
- Present findings and recommendations through interactive dashboards.

## 🛠️ Tools & Technologies

- **Python** – Data cleaning, exploratory data analysis, and order simulation.
- **MySQL** – Data querying, aggregation, and validation.
- **Microsoft Excel** – PivotTables, KPI summaries, and an Excel dashboard.
- **Power BI** – Data modeling, DAX measures, and interactive reports.
- **CSV** – Storage for the cleaned menu and simulated order datasets.

## 📂 Repository Structure

```text
.
├── Swiggy Datasets/
│   ├── swiggy_menu_cleaned.csv
│   └── swiggy_synthetic_orders.csv
├── Swiggy_Dashboards_Datamodel/
│   ├── 01-executive-overview.png
│   ├── 02-city-restaurant-analysis.png
│   ├── 03-menu-category-pricing.png
│   ├── 04-simulated-orders-sales.png
│   ├── 05-simulated-delivery.png
│   ├── 06-insights-recommendations.png
│   ├── Excel_Dashboard.png
│   └── Swiggy_Data_Model.png
├── Swiggy_Project_Files/
│   ├── 01_Swiggy_Python_EDA.ipynb
│   ├── 02_Swiggy_Mysql.sql
│   ├── 03_Swiggy_Excel.xlsx
│   └── 04_Swiggy_PowerBI.pbix
├── Swiggy_Project_logos/
└── README.md
```

## 📊 Dataset Description

| Dataset | Rows | Description |
|---|---:|---|
| `swiggy_menu_cleaned.csv` | 1,91,100 | Menu listings with city, restaurant name, dish, category, listed price, and rating fields. |
| `swiggy_synthetic_orders.csv` | 30,000 | Simulated orders with order date, quantity, status, delivery time, and delivered sales. |

The Power BI model uses **City** and **Category** lookup tables to filter both datasets. The **Year** slicer applies to simulated orders because the menu dataset has no date field.

## 📈 Dashboard Pages

| Page | What it shows | Key result |
|---|---|---|
| **1. Executive Overview** | Menu listings, simulated order and sales trends, and top cities and categories | **1,91,100** listings and **30,000** simulated orders |
| **2. City & Restaurant Analysis** | Leading cities and restaurant names by menu listings | **Bengaluru** leads with **18,332** listings, and **McDonald’s** leads by restaurant name with **12,833** |
| **3. Menu Category & Pricing Analysis** | Price range, city-level median prices, and category rankings | Median listed price of **₹229.00** and **23,177** listings in *Recommended* |
| **4. Simulated Orders & Delivered Sales Trends** | Yearly simulated order counts and delivered sales from 2015 to 2025 | **2016** had the most simulated orders at **2,790** |
| **5. Simulated Delivery & Cancellation Analysis** | Order status, cancellation rate, and average delivery time | **10.12%** cancellation rate and **40.06 minutes** average delivery time |
| **6. Business Insights & Recommendations** | Findings on coverage, pricing, and simulated operations | Verify extreme prices and use actual order records to assess cancellation patterns |

## 📌 Key Performance Indicators (KPIs)

| KPI | Result |
|---|---:|
| Cleaned menu listings | 1,91,100 |
| Median listed price | ₹229.00 |
| Listed price range | ₹0.95–₹8,000.00 |
| Total simulated orders | 30,000 |
| Simulated delivered sales | ₹1,45,00,779.80 |
| Simulated delivered orders | 26,963 |
| Simulated cancelled orders | 3,037 |
| Simulated cancellation rate | 10.12% |
| Average delivery time for simulated delivered orders | 40.06 minutes |

## 💡 Key Learnings

- Cleaned menu data in Python by trimming text and removing duplicate records.
- Used MySQL queries and Excel PivotTables to summarise results and cross-check headline KPIs.
- Built one-to-many relationships so shared City and Category slicers could filter both datasets.
- Created DAX measures for menu counts, prices, simulated sales, and delivery performance.
- Labelled simulated results clearly so readers can interpret findings in context.

## 🚀 Project Outcome

The project covers the full data analytics workflow. Python cleans the menu data and supports exploratory analysis. MySQL is used to query and validate results. One Excel dashboard and six interactive Power BI report pages present KPIs, business insights, and recommendations.

## 👩‍💻 Author

**Vallepu Kalpana**  
Computer Science graduate, RGUKT Basar  
Python | SQL | Microsoft Excel | Power BI | Data Analytics
