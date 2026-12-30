# SQL Data Analytics Project – Sales Performance & Customer Insights

## 📌 Project Overview

This project demonstrates end-to-end data analysis using **PostgreSQL and SQL**, covering Exploratory Data Analysis (EDA), Advanced Data Analytics, and Business Intelligence reporting.

The main objective is to analyze sales transactions, customer behavior, and product performance to identify meaningful business insights and support data-driven decision-making.

The project is divided into two major phases:

1. **SQL Exploratory Data Analysis (EDA)** – Understanding the dataset, exploring dimensions, analyzing measures, and identifying business trends.
2. **Advanced SQL Analytics** – Applying CTEs, subqueries, window functions, and analytical techniques to answer complex business questions.

## 🎯 Business Objectives

- Understand overall business performance through key metrics.
- Analyze customer demographics and purchasing behavior.
- Identify top-performing and underperforming products.
- Evaluate sales performance across product categories.
- Track sales trends over time.
- Analyze customer spending and purchasing patterns.
- Identify high-value customers through customer segmentation.
- Generate analytical reports to support business decisions.

## 🛠️ Tools & Technologies

| Tool | Purpose |
|---|---|
| PostgreSQL | Database management and SQL analysis |
| SQL | Data querying and business analysis |
| pgAdmin 4 | Database administration and query execution |
| Git & GitHub | Version control and project documentation |
| CSV Files | Source dataset |

## 📂 Dataset Description

The project uses three relational datasets stored in CSV format.

### 1. dim_customers

Contains customer demographic and identification information.

| Column | Description |
|---|---|
| customer_key | Unique customer key (Primary Key) |
| customer_id | Customer identification |
| customer_number | Customer reference number |
| first_name | Customer first name |
| last_name | Customer last name |
| country | Customer country |
| marital_status | Marital status |
| gender | Customer gender |
| birthdate | Customer date of birth |
| create_date | Customer creation date |

### 2. dim_products

Contains product information and product classifications.

| Column | Description |
|---|---|
| product_key | Unique product key (Primary Key) |
| product_id | Product identification |
| product_number | Product reference number |
| product_name | Product name |
| category_id | Category identification |
| category | Product category |
| subcategory | Product subcategory |
| maintenance | Maintenance information |
| cost | Product cost |
| product_line | Product line |
| start_date | Product start date |

### 3. fact_sales

Contains transactional sales information.

| Column | Description |
|---|---|
| order_number | Sales order number |
| product_key | Product reference (Foreign Key) |
| customer_key | Customer reference (Foreign Key) |
| order_date | Order date |
| shipping_date | Shipping date |
| due_date | Due date |
| sales_amount | Sales transaction amount |
| quantity | Quantity sold |
| price | Selling price |

## 🏗️ Database Architecture

The project follows a simple **Star Schema Data Model**, consisting of one fact table and two dimension tables.

- `dim_customers` – Customer information.
- `dim_products` – Product information.
- `fact_sales` – Sales transaction records.

### Database Relationships

- `dim_customers.customer_key` → `fact_sales.customer_key`
- `dim_products.product_key` → `fact_sales.product_key`

The fact table uses a composite primary key consisting of `order_number` and `product_key`.

## 🔍 Phase 1: SQL Exploratory Data Analysis (EDA)

The first phase focuses on understanding the dataset and identifying important business metrics.

### Step 1: Database Exploration

- Explore database tables using INFORMATION_SCHEMA.
- Examine table structures and column information.
- Understand relationships between fact and dimension tables.

**SQL Concepts:** INFORMATION_SCHEMA, SELECT.

### Step 2: Dimensions Exploration

Identify unique values and categories in the dataset.

Business questions:
- Which countries do our customers come from?
- What are the available product categories?
- What product subcategories exist?
- What products are available in each category?

**SQL Concepts:** DISTINCT, ORDER BY.

### Step 3: Date Exploration

Analyze the date range and customer age information.

Business questions:
- What are the first and last order dates?
- How many days of sales data are available?
- Who are the youngest and oldest customers?

**SQL Concepts:** MIN(), MAX(), AGE(), EXTRACT().

### Step 4: Measures Exploration

Calculate important business KPIs.

Business questions:
- What is the total sales revenue?
- How many items have been sold?
- What is the average selling price?
- How many unique orders exist?
- How many products and customers are available?

**SQL Concepts:** SUM(), AVG(), COUNT(), COUNT(DISTINCT).

### Step 5: Magnitude Analysis

Compare business metrics across different dimensions.

Business questions:
- How many customers belong to each country?
- What is the customer distribution by gender?
- How many products belong to each category?
- What is the average product cost by category?
- What is the total revenue generated by each product category?
- Which customers generate the highest revenue?
- How are sold quantities distributed across countries?

**SQL Concepts:** GROUP BY, ORDER BY, JOIN, Aggregate Functions.

### Step 6: Ranking Analysis

Identify the best and worst-performing business entities.

Business questions:
- Which five products generate the highest revenue?
- Which five products generate the lowest revenue?
- How can products be ranked based on their sales performance?

**SQL Concepts:** RANK(), ORDER BY, LIMIT, Subqueries, Window Functions.

## 📊 Phase 2: Advanced SQL Analytics

This phase focuses on answering complex business questions using advanced SQL techniques.

### Step 7: Change Over Time Analysis

Analyze how business performance changes over different time periods.

Business questions:
- What is the total sales revenue by year and month?
- How many customers purchase products each month?
- What is the monthly sales quantity?
- How can sales trends be analyzed over time?

**SQL Concepts:**
- EXTRACT()
- DATE_TRUNC()
- TO_CHAR()
- GROUP BY

### Step 8: Cumulative Analysis

Analyze progressive business growth over time.

Business questions:
- What is the running total of monthly sales?
- How does cumulative yearly revenue change?
- What is the moving average of product prices over time?

**SQL Concepts:**
- SUM() OVER()
- AVG() OVER()
- Window Functions
- ORDER BY

### Step 9: Performance Analysis

Compare current sales performance with historical performance and average sales.

Business questions:
- How does yearly product sales performance compare with the product's average sales?
- Which products show an increase or decrease in year-over-year sales?
- How does monthly product performance compare with previous months?
- Which products are performing above or below their average sales?

**SQL Concepts:**
- CTE
- LAG()
- AVG() OVER()
- PARTITION BY
- CASE WHEN
- Year-over-Year (YOY) Analysis
- Month-over-Month (MOM) Analysis

### Step 10: Part-to-Whole Analysis

Understand how individual categories contribute to overall business performance.

Business questions:
- Which product categories contribute the most to total sales?
- What percentage of total revenue comes from each category?
- How can individual category performance be compared with overall business revenue?

**SQL Concepts:**
- CTE
- SUM()
- SUM() OVER()
- Percentage Calculations
- Window Functions

### Step 11: Data Segmentation Analysis

Divide products and customers into meaningful business segments.

**Product Segmentation**

Classify products based on their cost:

- Below 100
- 100–500
- 500–1,000
- Above 1,000

**Customer Segmentation**

Classify customers based on spending behavior and purchasing history:

- **VIP:** Customers with at least 12 months of purchasing history and spending above 5,000.
- **Regular:** Customers with at least 12 months of purchasing history and spending of 5,000 or less.
- **New:** Customers with less than 12 months of purchasing history.

Business objective:
Understand customer value and identify different customer groups for targeted business strategies.

**SQL Concepts:** CASE WHEN, CTE, GROUP BY, Aggregate Functions.

## 📑 Phase 3: Customer Analytics Report

Created a reusable SQL View named `report_customers` to consolidate important customer information and purchasing metrics.

### Customer Report Features

**Customer Information**
- Customer ID
- Customer Name
- Customer Age
- Age Group

**Customer Purchasing Metrics**
- Total Orders
- Total Sales
- Total Quantity Purchased
- Total Products Purchased
- Last Order Date
- Customer Purchasing Lifespan

**Business KPIs**
- Customer Segment (VIP, Regular, New)
- Average Order Value (AOV)
- Average Monthly Spend
- Customer Age Segmentation

### SQL Concepts Used

- CREATE VIEW
- Common Table Expressions (CTEs)
- LEFT JOIN
- CASE WHEN
- Aggregate Functions
- Date Functions
- Subqueries

## 🧠 Key SQL Skills Demonstrated

Through this project, I practiced and implemented:

1. Database creation and relational table design.
2. Primary Keys and Foreign Keys.
3. CSV data importing using COPY.
4. Data exploration and validation.
5. SQL Joins and Aggregations.
6. GROUP BY and HAVING.
7. Common Table Expressions (CTEs).
8. Subqueries.
9. Window Functions.
10. Ranking Functions (RANK).
11. LAG() for historical comparisons.
12. Running totals and moving averages.
13. Date and Time Functions.
14. CASE WHEN for conditional segmentation.
15. CREATE VIEW for reusable analytical reporting.

## 💡 Business Value

This project demonstrates how SQL can transform raw transactional data into meaningful business insights.

The analysis helps businesses:

- Monitor overall sales performance.
- Identify profitable product categories.
- Understand customer purchasing behavior.
- Recognize high-value customers.
- Track historical sales growth.
- Compare product performance.
- Support customer segmentation and business planning.

## 📁 Project Structure

```text
SQL-Data-Analytics-Project/
│
├── datasets/
│   └── flat-files/
│       ├── dim_customers.csv
│       ├── dim_products.csv
│       └── fact_sales.csv
│
├── scripts/
│   ├── 01_database_setup.sql
│   ├── 02_eda_analysis.sql
│   ├── 03_advanced_analytics.sql
│   └── 04_customer_report.sql
│
├── README.md
│
└── LICENSE
```

## 🚀 How to Run This Project

Follow these steps to execute the project on your local machine.

**Step 1: Install PostgreSQL**

Install PostgreSQL and pgAdmin 4.

**Step 2: Create the Database**

```sql
CREATE DATABASE sql_eda_project;
```

Connect to the newly created database.

**Step 3: Create Tables**

Execute the database setup SQL script to create:

- dim_customers
- dim_products
- fact_sales

**Step 4: Import CSV Files**

Update the CSV file paths according to your local system.

```sql
COPY dim_customers
FROM 'D:/SQL/sql-data-analytics-project/datasets/flat-files/dim_customers.csv'
DELIMITER ','
CSV HEADER;
```

Repeat the COPY command for the other two datasets.

**Step 5: Perform SQL EDA**

Execute `02_eda_analysis.sql` to explore the database and analyze business metrics.

**Step 6: Perform Advanced Analytics**

Execute `03_advanced_analytics.sql` to perform time-based analysis, cumulative analysis, performance analysis, part-to-whole analysis, and segmentation.

**Step 7: Generate Customer Report**

Execute `04_customer_report.sql` to create and query the customer analytics view.

## 📌 Conclusion

This project strengthened my practical understanding of SQL and relational database management through real-world business analysis scenarios.

By combining SQL EDA with advanced analytical techniques, I developed the ability to explore datasets, calculate business KPIs, identify performance trends, segment customers, and generate reusable analytical reports.

The project demonstrates my ability to use PostgreSQL to solve business problems and convert raw sales data into actionable insights.

---

## 👨‍💻 Author

**Navneet Kumar**

Aspiring Data Analyst | SQL | PostgreSQL | Python | Power BI | Advanced Excel

- GitHub: [nknavneetkumar94-coder]
- LinkedIn: [linkedin.com/in/navneet-kumar-a4ba01212]

*Thank you for visiting my project!*
