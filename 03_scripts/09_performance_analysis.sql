/*
===============================================================================
Performance Analysis (Year-over-Year, Month-over-Month)
===============================================================================
Purpose:
    - To measure the performance of products, customers, or regions over time.
    - For benchmarking and identifying high-performing entities.
    - To track yearly trends and growth.

SQL Functions Used:
    - LAG(): Accesses data from previous rows.
    - AVG() OVER(): Computes average values within partitions.
    - CASE: Defines conditional logic for trend analysis.
===============================================================================
*/

--Performance Analysis

/*Analyze the yearly performance of products by comparing their sales 
to both average performance if the product and the previous year's sales*/
SELECT 
	order_year,
	product_name,
	current_sales,
	AVG(current_sales) OVER(PARTITION BY product_name)                                     AS avg_sales,
	total_quantity,
	current_sales - AVG(current_sales) OVER(PARTITION BY product_name)                     AS diff_avg,
	CASE 
		 WHEN current_sales - AVG(current_sales) OVER(PARTITION BY product_name) > 0 THEN 'Above Avg'
		 WHEN current_sales - AVG(current_sales) OVER(PARTITION BY product_name) < 0 THEN 'Below Avg'
		 ELSE 'Avg'
		 END                                                                                 AS avg_change,
	-- Year-over-Year Analysis
	LAG(current_sales) OVER(PARTITION BY product_name ORDER BY order_year)                 AS py_sales,
	current_sales - LAG(current_sales) OVER(PARTITION BY product_name ORDER BY order_year) AS diff_py,
	CASE 
	     WHEN current_sales - LAG(current_sales) OVER(PARTITION BY product_name ORDER BY order_year) > 0 THEN 'Increase'
		 WHEN current_sales - LAG(current_sales) OVER(PARTITION BY product_name ORDER BY order_year) < 0 THEN 'Decrease'
		 ELSE 'NO Change'
		 END                                                                                 AS py_change
FROM (
  	SELECT 
  		YEAR(s.order_date)  AS order_year,
  		p.product_name      AS product_name,
  		SUM(s.sales_amount) AS current_sales,
  		SUM(s.quantity)     AS total_quantity
  	FROM gold.fact_sales s
  	LEFT JOIN gold.dim_products p
  		ON s.product_key = p.product_key
  	WHERE s.order_date IS NOT NULL
  	GROUP BY 
  		YEAR(s.order_date),
  		p.product_name
	)t
ORDER BY 
	product_name,
	order_year;
