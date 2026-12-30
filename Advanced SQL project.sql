'''
--Now i start the Advanced Analytics SQL project . now i have continued the SQL EDA project data for Analytical task perform on the same 
---so if any one choose the same so kindly first cretae the data base and create the table , primary key forgion key , and upload the CSV files 
--from your location ,'where you have store the data set'.


--Advanced Data Analytics 
-'Answer Busniess Question'
--:--Complex Queries
--:--Windows Functions 
--:--CTE
--:--Subquires
--:-- Reports 


--Step 7:- Change Over time 
Analyze how a measure evolves over time.
Helps track trends and identify seasonality in your data
{ [Measure] BY [Date Dimension]
--Example like :-
--Total sales By year
-- Avg cost by month 

'''

--Analyze Sales performance Over Time.
-- Here i have checked the over the year and month:- total sales, total customers, total quantity, 
SELECT 
  EXTRACT (YEAR FROM order_date) As order_year,
  EXTRACT (MONTH FROM order_date) As order_month,
  SUM(sales_amount) AS total_sales,
  COUNT(DISTINCT customer_key) AS total_customers,
  SUM(quantity) As total_quantity
  FROM fact_sales
  WHERE order_date IS NOT NULL
  GROUP BY order_month,order_year
  ORDER BY order_month,order_year;

--DATE_TRUNC()

SELECT 
  DATE_TRUNC('month' ,order_date):: DATE	As order_year,
  SUM(sales_amount) AS total_sales,
  COUNT(DISTINCT customer_key) AS total_customers,
  SUM(quantity) As total_quantity
  FROM fact_sales
  WHERE order_date IS NOT NULL
  GROUP BY DATE_TRUNC('month' ,order_date)
  ORDER BY DATE_TRUNC('month' ,order_date);

---TO_CHAR(order_date, 'DD-MM-YYYY')

SELECT 
    TO_CHAR(order_date, 'Month YYYY') AS order_date,
	SUM(sales_amount) AS total_sales,
	COUNT(DISTINCT customer_key) AS total_customers,
	SUM(quantity) As total_quantity
	FROM fact_sales
	WHERE order_date IS NOT NULL 
	GROUP BY TO_CHAR(order_date, 'Month YYYY')
	ORDER BY TO_CHAR(order_date, 'Month YYYY');


'''
--STEP:-8 Cumulative Ananlysis
--Aggregate the data prodressively Over time.
--Helps to understand whether our business is growing or declining.
--{[Cumulative Measure] BY [Date Dimension]
Example
Runing Total sales BY year 
Moving AVG of sales BY month 
'''

---Calculate the total sales per month 
--and the runing total of sales over time 

SELECT
    order_month,
    total_sales,
	SUM(total_sales) OVER (ORDER BY order_month) AS running_total_sales,
	ROUND (AVG(avg_price) OVER(ORDER BY order_month),2) As moving_avg_price
-- Windows function
FROM
(
    SELECT
        DATE_TRUNC('month', order_date)::DATE AS order_month,
        SUM(sales_amount) AS total_sales,
		AVG(price) AS avg_price
    FROM fact_sales
    WHERE order_date IS NOT NULL
    GROUP BY DATE_TRUNC('month', order_date)
) AS t
ORDER BY order_month;


---Calculate the total sales per year 
--and the runing total of sales over time 

SELECT 
     order_year,
	 total_sales,
	 SUM(total_sales) OVER (ORDER BY order_year) AS runing_total_sales,
	 ROUND(AVG(avg_price) OVER(ORDER BY order_year),2)AS moving_avg_price
--Windows functions
FROM
(
SELECT 
    DATE_TRUNC('year',order_date)::DATE AS order_year ,
	SUM(sales_amount) AS total_sales,
	AVG(price) AS avg_price
	FROM fact_sales
	WHERE order_date IS NOT NULL 
	GROUP BY DATE_TRUNC('year',order_date)
) AS t 
ORDER BY order_year;

'''''
--STEP:-9 Performance Ananlysis
comparing the current value to a target value.
Helps measures sucess and compare performance. 

Eample

compare:- current[measure]-target[measure]
Current sales -Avg sales
Current year sales - previous year sales (YOY)
Current sales - Lowest sales 

Performance Analysis (Year-over-Year, Month-over-Month)
Purpose:
    - To measure the performance of products, customers, or regions over time.
    - For benchmarking and identifying high-performing entities.
    - To track yearly trends and growth.

SQL Functions Used:
    - LAG(): Accesses data from previous rows.
    - AVG() OVER(): Computes average values within partitions.
    - CASE: Defines conditional logic for trend analysis.


Analyze the yearly performance of products by comparing their sales 
to both the average sales performance of the product and the previous year's sales */

''''

--Analyze the yearly performance of products by comparing each
--products sales to both its avg sales performance and the previous years sales.

WITH yearly_product_sales AS
(
SELECT
     p.product_name,
     EXTRACT (year FROM DATE_TRUNC('year',order_date)::DATE) AS order_year,
	 SUM(f.sales_amount) AS total_sales
	 FROM fact_sales AS f
	 LEFT JOIN dim_products AS p
	 ON f.product_key=p.product_key
     WHERE order_date IS NOT NULL
	 GROUP BY order_year,p.product_name
	 
)
SELECT 
     order_year,
	 product_name,
	 total_sales,	 
	 ROUND(AVG(total_sales) OVER (PARTITION BY product_name),2) AS avg_sales,
	 total_sales-ROUND(AVG(total_sales) OVER (PARTITION BY product_name),2) AS diff_avg,
	 CASE 
	     WHEN total_sales-ROUND(AVG(total_sales) OVER (PARTITION BY product_name),2)>0 THEN 'ABove Avg'
		 WHEN total_sales-ROUND(AVG(total_sales) OVER (PARTITION BY product_name),2)<0 THEN 'Below Avg'
		 ELSE 'Avg'
	 END avg_change,
--- Year Over Year Analysis 
	 LAG(total_sales) OVER (PARTITION BY product_name ORDER BY order_year) AS py_sales,
	 total_sales-LAG(total_sales) OVER (PARTITION BY product_name ORDER BY order_year) As diff_py,
	 CASE 
	     WHEN total_sales-LAG(total_sales) OVER (PARTITION BY product_name ORDER BY order_year)>0 THEN 'Increase'
		 WHEN total_sales-LAG(total_sales) OVER (PARTITION BY product_name ORDER BY order_year)<0 THEN 'Decrease'
		 ELSE 'No change'
	 END p_change
	 FROM yearly_product_sales
	 ORDER BY product_name,order_year;
	 

--Analyze the monthly performance of products by comparing each
--products sales to both its avg sales performance and the previous monthly sales.



WITH monthly_product_sales AS
(
SELECT
     p.product_name,
     EXTRACT (month FROM DATE_TRUNC('month',order_date)::DATE) AS order_month,
	 SUM(f.sales_amount) AS total_sales
	 FROM fact_sales AS f
	 LEFT JOIN dim_products AS p
	 ON f.product_key=p.product_key
     WHERE order_date IS NOT NULL
	 GROUP BY p.product_name,order_month
	 
)
SELECT 
     order_month,
	 product_name,
	 total_sales,	 
	 ROUND(AVG(total_sales) OVER (PARTITION BY product_name),2) AS avg_sales,
	 total_sales-ROUND(AVG(total_sales) OVER (PARTITION BY product_name),2) AS diff_avg,
	 CASE 
	     WHEN total_sales-ROUND(AVG(total_sales) OVER (PARTITION BY product_name),2)>0 THEN 'ABove Avg'
		 WHEN total_sales-ROUND(AVG(total_sales) OVER (PARTITION BY product_name),2)<0 THEN 'Below Avg'
		 ELSE 'Avg'
	 END avg_change,
--- month Over month Analysis 
	 LAG(total_sales) OVER (PARTITION BY product_name ORDER BY order_month) AS py_sales,
	 total_sales-LAG(total_sales) OVER (PARTITION BY product_name ORDER BY order_month) As diff_py,
	 CASE 
	     WHEN total_sales-LAG(total_sales) OVER (PARTITION BY product_name ORDER BY order_month)>0 THEN 'Increase'
		 WHEN total_sales-LAG(total_sales) OVER (PARTITION BY product_name ORDER BY order_month)<0 THEN 'Decrease'
		 ELSE 'No change'
	 END p_change
	 FROM monthly_product_sales
	 ORDER BY product_name,order_month;

'''
--STEP10- Part-to-Whole (proportional Analysis) 
Analze how an individual part is performing compared to the overall,
allowing us to understand which category has the greatest impact on the business.
Example:-
{ [Measure]/[Total[Measure])*100 BY [Dimension]
  (sales/Total_sales)*100 BY category
  (Quantity/Total Quantity)*100 BY country
  
Part-to-Whole Analysis
Purpose:
    - To compare performance or metrics across dimensions or time periods.
    - To evaluate differences between categories.
    - Useful for A/B testing or regional comparisons.

SQL Functions Used:
    - SUM(), AVG(): Aggregates values for comparison.
    - Window Functions: SUM() OVER() for total calculations.

'''
--Which categories contribute the most to overall sales?
WITH category_overall_sales AS
(
SELECT 
    p.category,
	SUM(sales_amount) As total_sales 
	FROM fact_sales As f 
	LEFT JOIN dim_products As p
	ON f.product_key=p.product_key
	GROUP BY category
)
SELECT 
    category,
	total_sales,
	SUM(total_sales) OVER() As overall_sales,
	CONCAT(ROUND((total_sales/(SUM(total_sales) OVER()))*100,2), '%') AS percentage_of_total
	FROM category_overall_sales
	ORDER BY total_sales DESC;
'''	
--STEP 11:- Data Segmentation Analysis
Group the data based on a specific range.
Help understand the correlation between two measures.
Example:-
 { [Measure] BY [Mesure]
total product BY sales Range 
total customers BY Age
Purpose:
    - To group data into meaningful categories for targeted insights.
    - For customer segmentation, product categorization, or regional analysis.

SQL Functions Used:
    - CASE: Defines custom segmentation logic.
    - GROUP BY: Groups data into segments.	
'''

--Segment products into cost ranges and 
--count how many products fall into each segment*/
WITH product_cost_range As
(
SELECT 
  Product_key,
  product_name,
  cost,
  CASE WHEN cost<100 THEN 'Below 100'
       WHEN cost Between 100 and 500 THEN '100-500'
	   WHEN cost Between 500 and 1000 THEN '500-1000'
	   ELSE 'above 1000'
  END cost_range
  FROM dim_products
)
  SELECT 
     
	   cost_range,
	   COUNT(DISTINCT product_key) AS total_products
       FROM product_cost_range 
	   GROUP BY cost_range
	   ORDER BY total_products DESC

/*Group customers into three segments based on their spending behavior:
	- VIP: Customers with at least 12 months of history and spending more than €5,000.
	- Regular: Customers with at least 12 months of history but spending €5,000 or less.
	- New: Customers with a lifespan less than 12 months.
And find the total number of customers by each group
*/
WITH customer_spending AS
(
SELECT 
   MIN(f.order_date) As first_order,
   MAX(f.order_date) AS last_order,
   (
   (EXTRACT(YEAR FROM MAX(f.order_date))-EXTRACT(YEAR FROM MIN(f.order_date)))*12
   +(EXTRACT(MONTH FROM MAX(f.order_date))-EXTRACT(MONTH FROM MIN(f.order_date)))) AS order_range_months,
   c.customer_key,
   SUM(f.sales_amount) AS total_sales
   FROM fact_sales AS f
   LEFT JOIN dim_customers As c
   ON f.customer_key=c.customer_key
   GROUP BY c.customer_key
   
)
SELECT 
  customer_segment,
  COUNT(customer_key) AS total_customers
  FROM(
    SELECT 
    customer_key,
	total_sales,
	order_range_months,
	CASE WHEN order_range_months>=12 AND total_sales>5000 THEN 'VIP'
	     WHEN order_range_months>=12 AND total_sales<=5000 THEN 'Regular'
		 ELSE 'New'
	END customer_segment
	FROM customer_spending) AS t
GROUP BY customer_segment
ORDER BY total_customers DESC

'''

===============================================================================
Customer Report
===============================================================================
Purpose:
    - This report consolidates key customer metrics and behaviors

Highlights:
    1. Gathers essential fields such as names, ages, and transaction details.
	2. Segments customers into categories (VIP, Regular, New) and age groups.
    3. Aggregates customer-level metrics:
	   - total orders
	   - total sales
	   - total quantity purchased
	   - total products
	   - lifespan (in months)
    4. Calculates valuable KPIs:
	    - recency (months since last order)
		- average order value
		- average monthly spend

-- Create Report: gold.report_customers
'''
CREATE view report_customers AS 

WITH base_query AS
(
SELECT 
    f.order_number,
	f.product_key,
	f.order_date,
	f.sales_amount,
	f.quantity,
	c.customer_key,
	c.customer_number,
	CONCAT(c.first_name, ' ',c.last_name) AS customers_name,
	EXTRACT(year FROM AGE(current_date,birthdate)) AS Age
	FROM fact_sales AS f
	LEFT JOIN dim_customers AS c
	ON f.customer_key=c.customer_key
	WHERE order_date IS NOT NULL 
)
,customer_aggregation AS
(
SELECT
    customer_key,
	customer_number,
	customers_name,
	Age,
	COUNT(DISTINCT order_number) As total_orders,
	SUm(sales_amount) As total_sales,
	SUM(quantity) AS total_quantity,
	COUNT(DISTINCT product_key) AS total_products,
	MAX(order_date) AS last_order_date,
	(
   (EXTRACT(YEAR FROM MAX(order_date))-EXTRACT(YEAR FROM MIN(order_date)))*12
   +(EXTRACT(MONTH FROM MAX(order_date))-EXTRACT(MONTH FROM MIN(order_date)))) AS order_range_months
FROM base_query
GROUP BY 
    customer_key,
	customer_number,
	customers_name,
	Age
) 

SELECT 
    customer_key,
	customer_number,
	customers_name,
	Age,
	CASE WHEN age<20 THEN 'Under 20'
	     WHEN age between 20 and 29 THEN '20-29'
		 WHEN age between 30 and 39 THEN  '30-39'
		 WHEN age between 40 and 49 THEN '40-49'
		 ELSE '50 and Above'
	END AS Age_group,
	CASE WHEN order_range_months>=12 AND total_sales>5000 THEN 'VIP'
	     WHEN order_range_months>=12 AND total_sales<=5000 THEN 'Regular'
		 ELSE 'New'
	END customer_segment,
	total_orders,
	total_sales,
	total_quantity,
	total_products,
	last_order_date,
	order_range_months,
	-- Compute average order value (AVO)
	CASE WHEN total_orders=0 THEN '0'
	     ELSE total_sales/total_orders 
	     END AS avg_order_value,
	-- Compute avg monthly spend
	ROUND(CASE WHEN order_range_months = 0 THEN total_sales
        ELSE total_sales / order_range_months
        END ,2) AS avg_monthly_spend
	
	FROM customer_aggregation;

	
--check the table in view 

SELECT 
customer_segment,
COUNT(customer_number) As total_customers,
SUM(total_sales) As total_sales
FROM report_customers
GROUP BY customer_segment;
FROM

from report_customers
















