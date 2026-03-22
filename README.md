# Supply Chain Sales Analytics Dashboard

## Project Overview
This project analyzes an online retail dataset to uncover key trends in revenue, product performance, geographic sales distribution, and customer order behavior.

The goal was to simulate a real-world business intelligence workflow by transforming raw transactional data into a structured data model and building interactive dashboards to drive insights and decision-making.

---

## Objectives
- Identify revenue trends over time
- Analyze top-performing products by revenue and quantity
- Understand geographic sales distribution and customer behavior
- Determine key drivers of order value and revenue growth

---

## Tools & Technologies
- **SQL (PostgreSQL)** – Data cleaning, transformation, and modeling  
- **Power BI** – Data visualization and dashboard creation  
- **Star Schema Modeling** – Fact and dimension table design  
- **DAX** – Measures and calculated metrics  

---

## Data Model
The dataset was transformed into a **star schema** to optimize analytical performance:

- **Fact Table**
  - `fact_orders` – transactional sales data (revenue, quantity, order details)

- **Dimension Tables**
  - `dim_products` – product details  
  - `dim_customers` – customer and country data  
  - `dim_date` – time-based attributes  

This structure enables efficient slicing and aggregation across multiple business dimensions.

---

## 💡 Key Skills Demonstrated
- Data cleaning and transformation (SQL)
- Star schema data modeling
- Business intelligence dashboard design (Power BI)
- Data storytelling and insight generation
- Analytical thinking and problem-solving

---

## How to Use This Project

1. Download the Power BI file from the `/powerbi` folder  
2. Open in Power BI Desktop  
3. Explore the dashboard pages:
   - Executive Overview  
   - Product Performance  
   - Geographic Performance  
   - Order Behavior  

*Note: Data transformations were performed using SQL prior to visualization.*

---

##  Dataset
The dataset used in this project is publicly available on Kaggle:

https://www.kaggle.com/datasets/viridianachow/online-retail-uci-dataset

---

## Dashboard Overview

### 1. Executive Overview
Provides a high-level summary of business performance:
- Total Revenue, Total Orders, and Average Order Value
- Monthly revenue and order trends
- Revenue distribution by country

---

### 2. Product Performance Analysis
Analyzes product-level performance:
- Top products by revenue and units sold
- Revenue contribution by product (treemap)
- Monthly revenue trends for top-performing products

---

### 3. Geographic Performance Analysis
Explores regional sales patterns:
- Revenue distribution across countries (map + bar charts)
- Order volume by country
- Average order value by country

---

### 4. Order Behavior Analysis
Focuses on customer purchasing behavior:
- Average order value trends over time
- Average items per order
- Relationship between order volume and revenue

---

## Key Insights

### Revenue Trends
- Revenue steadily increases throughout the year, peaking in **November**
- A sharp decline in **December** suggests incomplete data or post-season slowdown

---

### Product Performance
- *Paper Craft Little Birdie* generated the highest revenue, driven almost entirely by **December sales**
- Several products show high unit sales but relatively lower revenue, indicating **lower-priced items**

---

### Geographic Insights
- The **United Kingdom dominates** both revenue and order volume
- International markets (e.g., Singapore, Netherlands) exhibit **higher average order values**, suggesting bulk or premium purchasing behavior

---

### Order Behavior
- Order value increases are primarily driven by **higher item counts per order**
- Strong positive correlation between **order volume and revenue**
- Growth appears to be **demand-driven rather than price-driven**

---

## Business Recommendations
- **Leverage high-performing products** (e.g., Little Birdie) for seasonal campaigns
- **Expand international strategy** to capitalize on higher-value customers
- **Optimize pricing strategies** for high-volume, low-revenue products
- **Investigate December data anomaly** to confirm completeness or seasonal trends

---

## Dashboard Preview

***Executive Overview
![Executive Overview](images/executive_overview.png)

*** Product Performance
![Product Performance](images/product-performance-analysis.png)

*** Geographic Performance
![Geographic Performance](images/geographic-performance-analysis.png)

*** Order Behavior
![Oder Behavior](images/order-behavior-analysis.png)

---

## What I Learned
- How to design and implement a **star schema data model**
- Writing SQL for **data cleaning and transformation**
- Building interactive dashboards in Power BI
- Translating data into **business insights and recommendations**

---

## Project Structure
/supply_chain_analytics_platform
│
├── sql/
│   ├── 01_setup_raw.sql
│   ├── 02_create_staging.sql
│   ├── 03_create_dim_products.sql
│   ├── 04_create_dim_customers.sql
│   ├── 05_create_dim_date.sql
│   ├── 06_create_fact_orders.sql
│   ├── 07_analytics_queries.sql
│   └── initial_examination.sql
│
├── powerbi/
│   └── supply_chain_dashboard.pbix
│
├── images/
│   ├── executive_overview.png
│   ├── product_performance.png
│   ├── geographic_performance.png
│   └── order_behavior.png
│
└── README.md

---

## Contact
If you’d like to connect or discuss this project:
- GitHub: [My GitHub Profile](https://github.com/LenynH)
