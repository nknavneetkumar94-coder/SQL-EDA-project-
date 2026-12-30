---First i have create the database  SQL EDA project and get the data from floder locations 

--CREATE THE TABLEs

DROP TABLE IF EXISTS dim_customers;
CREATE TABLE IF NOT EXISTS dim_customers
(
customer_key INT PRIMARY KEY,
customer_id INT,
customer_number VARCHAR(50),
first_name VARCHAR(50),
last_name VARCHAR(50),
country  VARCHAR(50),
marital_status VARCHAR(20),
gender VARCHAR(20),
birthdate DATE,
create_date DATE
);


DROP TABLE IF EXISTS dim_products;
CREATE TABLE IF NOT EXISTS dim_products
(
product_key INT PRIMARY KEY,
product_id INT,
product_number VARCHAR(50),
product_name VARCHAR(50),
category_id VARCHAR(50),
category VARCHAR(80),
subcategory VARCHAR(80),
maintenance VARCHAR(10),
cost Numeric(10,2),
product_line VARCHAR(50),
start_date date
);


DROP TABLE IF EXISTS fact_sales;
CREATE TABLE IF NOT EXISTS fact_sales
(
order_number VARCHAR(50),
product_key INT,
customer_key INT,
order_date date,
shipping_date date,
due_date date,
sales_amount INT,
quantity Numeric(10,2),
price Numeric(10,2),

    PRIMARY KEY (order_number, product_key),

    FOREIGN KEY (product_key)
        REFERENCES dim_products(product_key),

    FOREIGN KEY (customer_key)
        REFERENCES dim_customers(customer_key)
);





copy dim_customers
from 'D:\SQL\sql-data-analytics-project\sql-data-analytics-project\datasets\flat-files\dim_customers.csv'
DELIMITER ','
CSV Header;

COPY dim_products
FROM 'D:\SQL\sql-data-analytics-project\sql-data-analytics-project\datasets\flat-files\dim_products.csv'
DELIMITER ','
CSV Header;

COPY fact_sales
FROM 'D:\SQL\sql-data-analytics-project\sql-data-analytics-project\datasets\flat-files\fact_sales.csv'
DELIMITER ','
CSV HEADER;


--- let's i ahve the dataset tables now i found Dimension and Measure at every tables 
---Dimension :- Dimension are like category, country , customer_id,first_name  these are called dimension columns that's 
--i have clear that dimension columns are which not inlcude numerice value and also does not make sense and aggergrate the cloumns are called Dimension table 

--Dimension :- WHO,WHAT,WHERE,WHEN.
--Measure :- How Much, How Many, How Oftan.
--Dimension Table= Descriptive information;Fact Table= Transactional measurments.

--EDA (Exploratory Data Analysis) Project Road map
--Step1:- Database Exploration
--Step2:-Dimensions Exploration
--Step3:-Date Exploration
--Step4:- Measures Exploration
--Step5:-Magnitude
--Step6:- Ranking (Top N - Bottom N)



--Step1:- Database Exploration


--Explore all objects in the database
Select * from INFORMATION_SCHEMA.TABLES;

--Explore All columns in the database
SELECT * FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME='dim_customers'

--Step2:-Dimensions Exploration
--Identifying the unique values(or categories) in each dimension.
--Recognizing how data might be grouped or segmented, which is useful for later analysis.
--Use by DISTINCT

--Explore all countries our customers come from 

SELECT 
  DISTINCT country As Total_Country --Here we have six countries
FROM dim_customers;

---Explore All product categories " The Major Divisions"

SELECT 
   DISTINCT 
   category,
   subcategory,
   product_name 
FROM dim_products
ORDER BY category, subcategory,product_name;

--Step3:-Date Exploration
--identify the earliest and latest dates (boundaries)
--understand the scope of the data and the timespan
--i have used MIN ans Max [Date Dimension]

--find the first and the last date orders
--How many days of sales are avaiable
SELECT 
    MIN(order_date) AS first_order_date,
    MAX(order_date) AS last_order_date,
    MAX(order_date)- MIN(order_date) AS order_range_days
	FROM fact_sales;
SELECT * FROM fact_sales

--Find the youngest and the oldest customers

SELECT 
     MAX(birthdate) as Youngest,
	 EXTRACT(YEAR FROM AGE(CURRENT_DATE,MAX(birthdate))) As youngest_age_years
FROM dim_customers;


SELECT 
MIN(birthdate) as oldest,
EXTRACT(YEAR FROM AGE(CURRENT_DATE,MIN(birthdate))) AS oldest_age_years
FROM dim_customers;

--Step4:- Measures Exploration
--Calulate the key metric of the busniess(big numbers)
--Highest level of aggregation Lowest level of details 

--Find the total sales 

SELECT 
  SUM(Sales_amount) As total_sales
FROM fact_sales;

--Find how many items are sold 
SELECT 
  SUM(quantity) As total_Quantity
FROM fact_sales;

--Find the avergae selling price
SELECT 
 ROUND( AVG(price),2) As avg_price
FROM fact_sales;

--Find the total number of orders
SELECT 
  COUNT(order_number) As total_orders,
  COUNT (DISTINCT order_number) As total_orders1 -- this is right query 
FROM fact_sales;

--find the total muber of products
SELECT 
   COUNT(DISTINCT product_key) AS total_products
FROM dim_products;

---find the total nuber of customers 
SELECT 
COUNT(DISTINCT customer_key) As total_customers
FROM dim_customers;


--Find the total number of customers that has placed an orders 
SELECT 
COUNT(DISTINCT customer_key) As total_customers
FROM dim_customers;

--Genrate report that shows all key matrics of the business
SELECT 'Total Sales' As measure_name,SUM(Sales_amount) As measure_value FROM fact_sales
UNION ALL
SELECT 'Total_Qunatity'AS measure_name, SUM(quantity) As measure_value FROM fact_sales
UNION ALL 
SELECT 'AVG price' As measure_name, ROUND( AVG(price),2) As measure_value FROM fact_sales
UNION ALL 
SELECT 'Total_orders'AS measure_name,  COUNT (DISTINCT order_number) AS measure_value FROM fact_sales
UNION ALL 
SELECT 'Total_products' AS measure_name, COUNT(DISTINCT product_key) AS measure_value FROM dim_products
UNION ALL 
SELECT 'Total_customers' As measure_name,COUNT(DISTINCT customer_key) As mesaure_value FROM dim_customers;

--Step5:-Magnitude Analysis
--Compare the measure values by the categories.
---it helps us understand the importance of different categories.
--[MEASURE] BY [DIMENSION]

--find the total customers by countries 
SELECT 
    country,
	COUNT(DISTINCT customer_key) As total_customers
FROM dim_customers
GROUP BY country
ORDER BY total_customers DESC;

--find the total customers by gender 
SELECT 
    gender,
	COUNT(DISTINCT customer_key) AS total_customers
FROM dim_customers
GROUP BY gender
ORDER BY total_customers DESC;

--find the products by category

SELECT 

	category,
	COUNT(DISTINCT product_key) As total_products
FROM dim_products
GROUP BY category
ORDER BY total_products DESC;	

--what is the avg costs in each category ?
SELECT 
     category,
	 ROUND(AVG(cost),2) As Avg_cost
	 FROM dim_products
	 GROUP BY category
	 ORDER BY Avg_cost DESC;

--what is the total revenue generated by each category?
SELECT 
     p.category,
	 SUM(f.sales_amount) AS total_revenue
	 FROM fact_sales as f
	 LEFT JOIN dim_products as p
	 ON p.product_key=f.product_key
	 GROUP BY p.category
	 ORDER BY total_revenue DESC;


--find total revenue is genrated by each customer?
SELECT 
     c.customer_key,
	 c.first_name,
	 c.last_name,
	 SUM(f.sales_amount) AS total_revenue
	 FROM fact_sales as f
	 LEFT JOIN dim_customers as c
	 ON c.customer_key=f.customer_key
	 GROUP BY  c.customer_key,
	 c.first_name,
	 c.last_name
	 ORDER BY total_revenue DESC;


--what the distribution of sold items across countries?
SELECT 
     c.country,
	 SUM(f.quantity) AS total_sold_items
	 FROM fact_sales as f
	 LEFT JOIN dim_customers as c
	 ON c.customer_key=f.customer_key
	 GROUP BY  c.country
	 ORDER BY total_sold_items DESC;

----Step6:- Ranking (Top N - Bottom N)
--Order the values od dimension by measure.
--TOP N performers  Bottom N performers
--RANK [DIMENSION] BY [MEASURES]

---Which 5 prodcuts genrate the highest revenue ?
SELECT 
  p.product_name,
  SUM(f.sales_amount) As Total_revenue
  FROM fact_sales As f 
  LEFT JOIN dim_products AS p 
  ON p.product_key=f.product_key
  GROUP BY p.product_name
  ORDER BY Total_revenue DESC Limit 5;



  
SELECT * FROM(
SELECT 
  p.product_name,
  SUM(f.sales_amount) As Total_revenue,
  RANk() OVER(ORDER BY SUM(f.sales_amount) DESC) AS rank_products
  FROM fact_sales As f 
  LEFT JOIN dim_products AS p 
  ON p.product_key=f.product_key
  GROUP BY p.product_name)t
  WHERE rank_products<=5;



  
--What are the 5 worst-performing products in terms of sales?

SELECT 
  p.product_name,
  SUM(f.sales_amount) As Total_revenue
  FROM fact_sales As f 
  LEFT JOIN dim_products AS p 
  ON p.product_key=f.product_key
  GROUP BY p.product_name
  ORDER BY Total_revenue ASC Limit 5;


