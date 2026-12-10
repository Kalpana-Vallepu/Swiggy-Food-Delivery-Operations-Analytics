# Swiggy-Food-Delivery-Operations-Analytics
# Swiggy Food Delivery & Operations Analytics

End-to-end data analytics portfolio project using **Python, MySQL, Excel, and Power BI**.

## Project Overview

This project analyses menu availability, restaurant coverage, categories, and listed prices. A separate simulated order dataset demonstrates how to analyse order volume, delivered sales, cancellations, and delivery time.

**Project scope** — 1,91,100 cleaned menu listings · 30,000 simulated orders · 4 Power BI model tables · 6 Power BI report pages · 1 Excel dashboard.

**Analysis period** — The simulated orders span **January 2015 to December 2025**. The menu dataset has no date field. The simulation is for this independent portfolio project and does not represent actual Swiggy transactions or operating performance.

## Business Objectives

- Compare menu coverage across cities and restaurant names.
- Identify the most common menu categories and compare listed prices across cities.
- Examine how simulated order volume and delivered sales vary by year.
- Measure simulated delivery completion, cancellations, and average delivery time.
- Identify which findings should be validated before making operational decisions.

## Tools and Technologies

| Tool | Use |
| --- | --- |
| Python, Pandas, and NumPy | Clean menu data, explore the datasets, and generate simulated orders |
| Matplotlib and Seaborn | Visualise distributions and rankings during exploratory analysis |
| MySQL and MySQL Workbench | Import both datasets and query counts, rankings, and yearly trends |
| Microsoft Excel | Build PivotTables and cross-check dashboard summaries |
| Power BI Desktop, Power Query, and DAX | Prepare report fields, model relationships, calculate KPIs, and build interactive pages |

## Project Workflow

Data understanding → Python cleaning and exploratory analysis → Simulated order generation → MySQL analysis → Excel summaries → Power BI modeling and DAX → Dashboard validation → Insights and recommendations.

## Dataset Description

| Power BI table | Rows | Grain and representative fields |
| --- | ---: | --- |
| `swiggy_menu_cleaned` | 1,91,100 | One row per menu listing. State, City, Restaurant Name, Location, Category, Dish Name, Price (INR), Rating, and Rating Count |
| `swiggy_synthetic_orders` | 30,000 | One row per simulated order. Order ID, Order Date, Year, Month, City, Restaurant Name, Category, Dish Name, Price (INR), Quantity, Status, Delivery Minutes, and Delivered Sales (INR) |
| `Dim_City` | Pending verification | One row per distinct City value across the two datasets |
| `Dim_Category` | Pending verification | One row per distinct Category value across the two datasets |

The original menu file has **1,97,430 rows**, **28 cities**, and **993 distinct restaurant names**. A restaurant-name count groups listings with the same name, including listings that may come from different outlets.

## Data Cleaning and Transformation

1. Checked the original menu data for missing values and duplicate rows.
2. Trimmed text fields and removed **6,330 duplicate rows**, leaving **1,91,100 menu listings**.
3. Used positive ratings with a positive rating count for the exploratory average rating.
4. Sampled menu rows with replacement using seed **42** to generate **30,000** simulated orders. Assigned dates across **2015–2025**, quantities from **1–3**, and a Delivered or Cancelled status.
5. Calculated delivered sales as listed price × quantity for delivered orders. Cancelled orders have zero delivered sales and blank delivery duration.

## Data Model and Relationships

![Power BI model showing Dim_City and Dim_Category linked to both data tables](Dashboards_and_Data_Model/Swiggy_Data_Model.png)

| Dimension | Many-side tables | Relationship |
| --- | --- | --- |
| `Dim_City[City]` | `swiggy_menu_cleaned[City]`, `swiggy_synthetic_orders[City]` | One-to-many, active, single direction |
| `Dim_Category[Category]` | `swiggy_menu_cleaned[Category]`, `swiggy_synthetic_orders[Category]` | One-to-many, active, single direction |

The screenshot shows four active relationships with filters flowing from the dimensions to both data tables. Shared slicers use dimension fields. The Year slicer uses the simulated orders table and applies to simulated metrics. The exact column pairs shown above follow the intended design. Verification in the relationship properties is **Pending**.

## DAX Measures and KPI Calculations

Representative DAX reconstructed from the documented definitions and table fields. An exact comparison with the live PBIX formulas is **Pending**.

```dax
Menu Listings = COUNTROWS ( swiggy_menu_cleaned )

Median Listed Price = MEDIAN ( swiggy_menu_cleaned[Price (INR)] )

Simulated Orders = COUNTROWS ( swiggy_synthetic_orders )

Simulated Delivered Sales = SUM ( swiggy_synthetic_orders[Delivered Sales (INR)] )

Delivered Orders =
CALCULATE (
    [Simulated Orders],
    KEEPFILTERS ( swiggy_synthetic_orders[Status] = "Delivered" )
)

Cancelled Orders =
CALCULATE (
    [Simulated Orders],
    KEEPFILTERS ( swiggy_synthetic_orders[Status] = "Cancelled" )
)

Cancellation Rate = DIVIDE ( [Cancelled Orders], [Simulated Orders] )

Average Delivery Time (min) =
CALCULATE (
    AVERAGE ( swiggy_synthetic_orders[Delivery Minutes] ),
    KEEPFILTERS ( swiggy_synthetic_orders[Status] = "Delivered" )
)
```

City and restaurant leaders rank by menu listing count. Peak Order Year ranks by simulated order count.

## Key Results

| KPI | Full-report result |
| --- | ---: |
| Cleaned menu listings | 1,91,100 |
| Leading city by menu listings | Bengaluru · 18,332 |
| Leading restaurant name by menu listings | McDonald’s · 12,833 |
| Largest displayed menu category | Recommended · 23,177 |
| Median listed price | ₹229.00 |
| Lowest listed price | ₹0.95 |
| Highest listed price | ₹8,000.00 |
| Simulated orders | 30,000 |
| Simulated delivered sales | ₹1,45,00,779.80 |
| Simulated peak order year | 2016 · 2,790 orders |
| Simulated delivered orders | 26,963 |
| Simulated cancelled orders | 3,037 |
| Simulated delivery rate | 89.88% |
| Simulated cancellation rate | 10.12% |
| Average simulated delivery time for delivered orders | 40.06 min |

## Excel Dashboard

![Excel dashboard showing KPI totals, yearly simulated trends, and top menu cities and categories](Dashboards_and_Data_Model/Excel_Dashboard.png)

The Excel dashboard uses pivot summaries to show yearly simulated orders and delivered sales, along with the top five cities and categories by menu listings. Its three headline totals match the Power BI Executive Overview.

## Six Interactive Power BI Report Pages

### 1. Executive Overview

![Executive Overview](Dashboards_and_Data_Model/01-executive-overview.png)

| Business question | Answer | Visual |
| --- | --- | --- |
| How many cleaned menu listings are available? | 1,91,100 | Card |
| How many orders were simulated? | 30,000 | Card |
| What were total simulated delivered sales? | ₹1,45,00,779.80 | Card |
| How did simulated orders and delivered sales vary by year? | Both peaked in 2016 and were lowest in 2024 within the simulation. | Two trend charts |
| Which city and category lead in listings? | Bengaluru with 18,332 and Recommended with 23,177. | Two ranked bar charts |

### 2. City & Restaurant Analysis

![City and Restaurant Analysis](Dashboards_and_Data_Model/02-city-restaurant-analysis.png)

| Business question | Answer | Visual |
| --- | --- | --- |
| Which city leads by menu listings? | Bengaluru with 18,332. | Card and bar chart |
| Which restaurant name leads by menu listings? | McDonald’s with 12,833. | Card and bar chart |
| Which cities make up the top five? | Bengaluru, Mumbai, Hyderabad, New Delhi, and Chennai. | Bar chart |
| Which restaurant names make up the top five? | McDonald’s, KFC, Burger King, Pizza Hut, and Domino’s Pizza. | Bar chart |

### 3. Menu Category & Pricing Analysis

![Menu Category and Pricing Analysis](Dashboards_and_Data_Model/03-menu-category-pricing.png)

| Business question | Answer | Visual |
| --- | --- | --- |
| What is the typical listed price? | The median is ₹229.00. | Card |
| How wide is the listed price range? | ₹0.95 to ₹8,000.00. | Two cards |
| Which of the five displayed cities has the highest median listed price? | Mumbai at ₹250.00. Bengaluru, Hyderabad, and New Delhi are at ₹239.00, and Chennai is at ₹221.00. | Bar chart |
| Which categories have the most listings in Power BI? | Recommended leads, followed by Desserts, Main Course, Beverages, and BURGERS. | Bar chart |

### 4. Simulated Orders & Delivered Sales Trends

![Simulated Orders and Delivered Sales Trends](Dashboards_and_Data_Model/04-simulated-orders-sales.png)

| Business question | Answer | Visual |
| --- | --- | --- |
| Which year had the most simulated orders? | 2016, with 2,790 orders and ₹13,82,042.18 in simulated delivered sales. | Card, trend chart, and yearly table |
| Which year had the fewest simulated orders? | 2024, with 2,637 orders and ₹12,57,121.62 in simulated delivered sales. | Trend charts and yearly table |
| How did the simulation end in 2025? | 2,741 orders and ₹13,12,857.49 in simulated delivered sales. | Yearly table |

### 5. Simulated Delivery & Cancellation Analysis

![Simulated Delivery and Cancellation Analysis](Dashboards_and_Data_Model/05-simulated-delivery.png)

| Business question | Answer | Visual |
| --- | --- | --- |
| How many simulated orders were delivered? | 26,963, or 89.88% of all simulated orders. | Card and donut chart |
| What was the simulated cancellation rate? | 10.12%, or 3,037 cancelled orders. | Card and donut chart |
| How long did delivered orders take on average? | 40.06 minutes. | Card |

### 6. Business Insights & Recommendations

![Business Insights and Recommendations](Dashboards_and_Data_Model/06-insights-recommendations.png)

| Business question | Answer | Visual |
| --- | --- | --- |
| Where is menu coverage strongest? | Bengaluru leads in listings. Compare listings per restaurant with total listings to distinguish menu size from restaurant coverage. | Insights and recommendations panels |
| Which menu results need review? | Check what “Recommended” contains and verify the ₹0.95 and ₹8,000.00 listings against the source. | Recommendations panel |
| What delivery patterns merit follow-up? | The simulated cancellation rate was 10.64% in Bengaluru versus 10.12% overall. Test this pattern against actual order records before drawing operational conclusions. | Insights panel |

## Business Insights

| Area | Insight |
| --- | --- |
| City coverage | Bengaluru leads the cleaned menu dataset with 18,332 listings. |
| Restaurant coverage | McDonald’s leads by listing count. This metric reflects menu representation across records sharing the same name. |
| Category and pricing | “Recommended” dominates the Power BI category view. The overall median is ₹229.00, while Mumbai leads the five displayed city medians at ₹250.00. |
| Simulated orders and sales | 2016 leads in simulated order count and delivered sales. Tracking sales per delivered order alongside order counts would show whether similar volumes produce similar sales. |
| Simulated delivery | The status breakdown reconciles to 30,000 orders, with an average of 40.06 minutes for delivered orders. |

## Business Recommendations

| Area | Recommended action |
| --- | --- |
| City coverage | Compare total listings and listings per restaurant. Use outlet identifiers when available to measure outlet coverage. |
| Category mapping | Audit “Recommended” and standardise labels before comparing it with specific food categories. |
| Pricing | Check unusually low and high prices against the source before defining price bands. |
| Orders and sales | Compare order volume with delivered sales per delivered order by city and year. |
| Cancellations | Use real transaction data to validate patterns and investigate reasons for cancellations. |

## Suggested Business Action Plan

| Suggested timing | Action | Suggested owner |
| --- | --- | --- |
| First review | Validate price extremes and review Recommended category labels. | Data analyst |
| Next reporting cycle | Add listings per restaurant and simulated sales per delivered order. | BI analyst |
| When actual orders are available | Examine delivery times and cancellations by city, year, and reason. | Operations analyst |

## Validation and Limitations

- **Headline KPIs** — The supplied Excel and Power BI dashboards agree on menu listings, simulated orders, and simulated delivered sales.
- **Status reconciliation** — 26,963 delivered + 3,037 cancelled = 30,000 orders. Dividing 3,037 by 30,000 gives **10.12%** after rounding.
- **Menu interpretation** — Menu listing counts describe availability in the source data. Revenue, order demand, and delivery results are simulated.
- **Pending verification** — Exact live DAX expressions, relationship column settings, slicer interactions, and reconciliation of category results across Python, Excel, and Power BI.

## Future Scope

Add outlet identifiers and standardised category mappings. If approved actual order records become available, compare real and simulated results and extend the analysis to cancellation reasons and delivery-time percentiles.

## Repository Contents

```text
README.md
README.txt
Dashboards_and_Data_Model/
  01-executive-overview.png
  02-city-restaurant-analysis.png
  03-menu-category-pricing.png
  04-simulated-orders-sales.png
  05-simulated-delivery.png
  06-insights-recommendations.png
  Excel_Dashboard.png
  Swiggy_Data_Model.png
```

Upload `README.md` and `Dashboards_and_Data_Model/` together at the repository root to display the images. `README.txt` is the plain-text copy. This package contains the README files and screenshots. The original notebook, SQL script, datasets, workbook, and PBIX are separate project files.

## Conclusion

The project shows how menu data can reveal coverage and pricing patterns and how simulated transactions can demonstrate order and delivery analysis. Python, MySQL, Excel, and Power BI take the project from data preparation to six report pages with documented KPIs and recommendations.

## Author

**Vallepu Kalpana**  
Aspiring Data Analyst · Computer Science graduate, RGUKT Basar  
Python · SQL · Microsoft Excel · Power BI · Data Analysis
