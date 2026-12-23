# FinSight – Retail Sales & Profitability Analysis

**FinSight** is an end-to-end data analytics project focused on analysing retail sales, profitability, customer behaviour, product performance and operational efficiency.

The project uses the Sample Superstore dataset to transform raw transactional data into structured, business-oriented insights using PostgreSQL, SQL and Power BI.

## Project Objectives

- Analyse overall retail sales and profitability.
- Identify high-performing and loss-making products.
- Understand regional and state-level business performance.
- Evaluate customer purchasing behaviour and repeat purchases.
- Investigate the relationship between discounts and profitability.
- Analyse shipping performance and delivery timelines.
- Develop an interactive business intelligence dashboard.

## Technology Stack

| Technology | Purpose |
|---|---|
| PostgreSQL | Database management and data processing |
| SQL | Data cleaning, transformation and analysis |
| DBeaver | Database administration and SQL execution |
| Microsoft Excel | Data inspection and supporting analysis |
| Power BI | Interactive dashboard and visualisation |

## Dataset

The project uses the Sample Superstore retail dataset.

The dataset contains transactional information, including:

- Order and shipping dates
- Customer information
- Product categories and sub-categories
- Geographic information
- Sales, quantity and discount
- Profit

**Dataset summary:**

| Metric | Value |
|---|---:|
| Transaction records | 10,194 |
| Unique orders | 5,111 |
| Unique customers | 804 |
| Total sales | 2,326,534.35 |
| Total profit | 292,296.81 |
| Overall profit margin | 12.56% |
| Units sold | 38,654 |

## Project Structure

```text
FinSight/
│
├── data/
│   ├── raw/
│   │   ├── sample_-_superstore.xls
│   │   └── Sample_Superstore.csv
│   │
│   └── processed/
│       ├── clean_superstore.csv
│       ├── customer_performance.csv
│       ├── monthly_performance.csv
│       ├── product_performance.csv
│       └── regional_performance.csv
│
├── sql/
│   └── SQL analysis and data preparation scripts
│
├── powerbi/
│   └── Dashboard and screenshots (in progress)
│
├── docs/
│   └── Project documentation and business insights
│
├── .gitignore
└── README.md
```

## Data Preparation and SQL Analysis

PostgreSQL was used to create a structured staging table and a cleaned analytical dataset.

The preparation process included:

1. Importing the raw Superstore dataset.
2. Converting date fields into PostgreSQL DATE values.
3. Converting sales, profit, quantity and discount fields into appropriate numeric data types.
4. Checking duplicate records and missing values.
5. Validating shipping dates against order dates.
6. Creating reusable analytical SQL views.

### Data Quality Checks

The cleaned dataset passed the following checks:

| Validation | Result |
|---|---:|
| Total records | 10,194 |
| Unique records | 10,194 |
| Negative sales records | 0 |
| Loss-making records | 1,901 |
| Invalid shipping dates | 0 |

Loss-making transactions were retained because negative profit represents a business outcome, not necessarily a data-quality issue.

## Analytical Areas

### 1. Sales Performance
- Overall sales and profitability
- Monthly sales and profit trends
- Order volume and units sold
- Profit margin analysis

### 2. Product Performance
- Category and sub-category performance
- Top-performing products
- Loss-making products
- Product-level profitability

### 3. Regional Performance
- Region-wise sales and profit
- State-level performance
- Geographic profitability comparisons
- Identification of loss-making states

### 4. Customer Analysis
- Top customers by sales and profit
- Repeat versus one-time customers
- Customer-level purchasing behaviour
- Customer profitability

### 5. Discount Analysis
- Discount-level profitability
- Discounted versus non-discounted sales
- Loss rates at different discount levels
- Products affected by discounting

### 6. Shipping Analysis
- Shipping mode performance
- Average shipping duration
- Shipping-related sales and profitability

## Key Business Metrics

The following metrics are calculated using SQL:

- Total Sales
- Total Profit
- Profit Margin
- Total Orders
- Unique Customers
- Units Sold
- Average Profit
- Average Shipping Duration

## Power BI Dashboard

The Power BI dashboard is currently under development.

Planned dashboard pages:

1. Executive Sales Overview
2. Product Performance Analysis
3. Regional Performance Analysis
4. Customer Analysis

The dashboard will include interactive filters, KPI cards, trend charts, comparisons and profitability visualisations.

## Project Status

- [x] Dataset preparation
- [x] PostgreSQL database setup
- [x] Data cleaning and validation
- [x] SQL analytical views
- [x] Sales, product, regional and customer analysis
- [x] Discount and shipping analysis
- [ ] Power BI dashboard development
- [ ] Final business insights and recommendations
- [ ] Project documentation and screenshots

## Purpose

This project demonstrates practical data analytics skills, including relational database management, SQL-based data transformation, business metric calculation and analytical problem-solving.

The goal is to turn transactional retail data into actionable business insights that can support better sales, pricing, customer and operational decisions.
