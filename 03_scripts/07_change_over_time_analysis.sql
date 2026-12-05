/*
===============================================================================
Change Over Time Analysis
===============================================================================
Purpose:
    - To track trends, growth, and changes in key metrics over time.
    - For time-series analysis and identifying seasonality.
    - To measure growth or decline over specific periods.

SQL Functions Used:
    - Date Functions: DATEPART(), DATETRUNC(), FORMAT()
    - Aggregate Functions: SUM(), COUNT(), AVG()
===============================================================================
*/

--Report by years
SELECT 
	YEAR(order_date)		         AS order_year,
	SUM(sales_amount)		         AS total_sales,
	SUM(quantity)			           AS total_quantity,
	COUNT(DISTINCT customer_key) AS total_custmers
FROM gold.fact_sales
WHERE order_date IS NOT NULL
GROUP BY YEAR(order_date)
ORDER BY YEAR(order_date);

--Report by Months across years
SELECT 
	YEAR(order_date)			       AS order_year,
	MONTH(order_date)			       AS order_month,
	SUM(sales_amount)		      	 AS total_sales,
	SUM(quantity)				         AS total_quantity,
	COUNT(DISTINCT customer_key) AS total_custmers
FROM gold.fact_sales
WHERE order_date IS NOT NULL
GROUP BY YEAR(order_date) , MONTH(order_date)
ORDER BY YEAR(order_date) , MONTH(order_date);


--Report by Months across years diffrent way
SELECT 
	DATETRUNC(MONTH,order_date)  AS order_month,
	SUM(sales_amount)			       AS total_sales,
	SUM(quantity)				         AS total_quantity,
	COUNT(DISTINCT customer_key) AS total_custmers
FROM gold.fact_sales
WHERE order_date IS NOT NULL
GROUP BY DATETRUNC(MONTH,order_date)
ORDER BY DATETRUNC(MONTH,order_date);

--Report by Months across years diffrent way using FORMAT
SELECT 
	FORMAT(order_date,'yyyy-MMM') AS order_month,
	SUM(sales_amount)			        AS total_sales,
	SUM(quantity)				          AS total_quantity,
	COUNT(DISTINCT customer_key)  AS total_custmers
FROM gold.fact_sales
WHERE order_date IS NOT NULL
GROUP BY FORMAT(order_date,'yyyy-MMM')
ORDER BY FORMAT(order_date,'yyyy-MMM');
