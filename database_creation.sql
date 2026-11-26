-- CREATE DATABASE sql_project_p1;

CREATE TABLE retail_sales (
	transactions_id INT PRIMARY KEY,
    sale_date DATE,
    sale_time TIME,
    customer_id INT,
    gender VARCHAR (10),
    age INT,
    category VARCHAR(30),
    quantity INT,
    price_per_unit FLOAT,
    cogs FLOAT,
    total_sale FLOAT
    
);
-- CHECKING INVALID DATA --
SELECT * FROM retail_sales
	WHERE
		transactions_id IS NULL 
        OR
        sale_date IS NULL
        or
        sale_time IS NULL
        OR
        customer_id IS NULL
        OR
        gender IS NULL
        OR
        age IS NULL
        OR
        category IS NULL
		OR
        quantity IS NULL
        OR
        price_per_unit IS NULL
        OR
        cogs IS NULL
        OR
        total_sale IS NULL;
        
-- Data cleaning--
DELETE FROM retail_sales
	WHERE
		transactions_id IS NULL 
        OR
        sale_date IS NULL
        or
        sale_time IS NULL
        OR
        customer_id IS NULL
        OR
        gender IS NULL
        OR
        age IS NULL
        OR
        category IS NULL
		OR
        quantity IS NULL
        OR
        price_per_unit IS NULL
        OR
        cogs IS NULL
        OR
        total_sale IS NULL;	
        
SELECT COUNT(*) FROM retail_sales;

-- **********DATA Exploration**************--

-- How Many Sales We Have??--
SELECT COUNT(*) AS total_sales FROM retail_sales;

-- HOW MANY UNIQUE CUSTOMERS WE HAVE? --
SELECT COUNT(DISTINCT customer_id) AS number_of_customers FROM retail_sales;

-- HOW MANY CATEGORIES--
SELECT COUNT(DISTINCT category) AS unique_category FROM retail_sales;
-- print category names--
SELECT DISTINCT category AS unique_category FROM retail_sales;

-- ********* DATA ANALYSIS AND BUSINESS BASED PROBLEMS ******** --

-- 1. Write a sql query to retrieve all columns for sales made on 2022-11-05--
SELECT * FROM retail_sales WHERE sale_date='2022-11-05';

-- 2. retrive transactions where category s clothing and sold more than 10 in month of NOV-2022--
SELECT * from retail_sales WHERE category='clothing'
and quantity>=4 
AND DATE_FORMAT(sale_date, '%Y-%m')='2022-11';
-- AND sale_date >= '2022-11-01'
-- AND sale_date < '2022-12-01';

-- checking total quantity of clothing category-- 
SELECT category, SUM(quantity) from retail_sales WHERE
category='clothing'  GROUP BY 1;

-- Calculate total sales for each category--
SELECT category, COUNT(*)AS total_orders, SUM(total_sale)AS net_sales 
FROM retail_sales GROUP BY category;

-- 4 find the avg age of customers from the category 
SELECT category, AVG(age) AS averageAge FROM retail_sales group by category;

-- 5 find the avg age of customers who purchased items from the category 'Beauty'--
SELECT AVG(age) AS averageAge FROM retail_sales WHERE category='Beauty';

-- Write a query to find all transc where the total_sale is >1000 --
SELECT * FROM retail_sales
WHERE total_sale>1000;

-- to find the total number of transactions (transaction_id) made by each gender in each  category

 SELECT category,gender, COUNT(*) AS tot_transactions FROM retail_sales 
 GROUP BY category, gender ORDER BY 1;
 
 
 -- Write a query to calculate the avg sales for each month. Find out best selling month in each year --
 SELECT YEAR(sale_date) AS year, MONTH(sale_date) AS month, MONTHNAME(sale_date) AS monthName,
 AVG(total_sale) AS avg_sale 
 FROM retail_sales group by YEAR(sale_date),
 MONTH(sale_date),
 MONTHNAME(sale_date)
 ORDER BY year,avg_sale DESC ;
 
 SELECT
    year,
    month,
    avg_sale
FROM
(
    SELECT
        EXTRACT(YEAR FROM sale_date) AS year,
        EXTRACT(MONTH FROM sale_date) AS month,
        AVG(total_sale) AS avg_sale,

        RANK() OVER (
            PARTITION BY EXTRACT(YEAR FROM sale_date)
            ORDER BY AVG(total_sale) DESC
        ) AS sales_rank

    FROM retail_sales
    GROUP BY 1, 2
) AS t1

WHERE sales_rank = 1;

-- find top 5 customers based on the highest total sales --
SELECT customer_id, SUM(total_sale) customerSale FROM retail_sales GROUP BY customer_id ORDER BY customerSale DESC
LIMIT 5;

-- FIND number of unique customers who purchased items from each category

SELECT category, COUNT(DISTINCT customer_id) AS uniquecustomers FROM retail_sales 
GROUP BY category;

-- To create each shift and number of orders (example morning<=12, Afternoon between 12 & 17, evening >17)
With hourly_Sale
AS(

SELECT *,
	CASE
		WHEN EXTRACT(HOUR FROM sale_time) <12 THEN 'Morning'
        WHEN EXTRACT(HOUR FROM sale_time) BETWEEN 12 AND 17 THEN 'Afternoon'
        ELSE 'Evening'
	END AS shifts
 FROM retail_sales)
 SELECT shifts,
 COUNT(*) AS total_orders
 FROM hourly_sale
 GROUP BY  shifts;
-- END OF PROJECT --
		
        