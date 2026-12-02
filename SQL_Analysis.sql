CREATE DATABASE coffee_shop_sales_db;

USE coffee_shop_sales_db;

SELECT * FROM coffee_shop_sales;

DESCRIBE coffee_shop_sales;

-- DATA CLEANING 
UPDATE coffee_shop_sales
SET transaction_date = STR_TO_DATE(transaction_date, '%d-%m-%Y');

ALTER TABLE coffee_shop_sales
MODIFY COLUMN transaction_date DATE;

UPDATE coffee_shop_sales
SET transaction_time = STR_TO_DATE( transaction_time, '%H:%i:%s') ;

ALTER TABLE coffee_shop_sales
MODIFY COLUMN transaction_time TIME;

ALTER TABLE coffee_shop_sales
CHANGE COLUMN ï»¿transaction_id transaction_id  INT;
DESCRIBE coffee_shop_sales; 

-- Total Sales by Month
SELECT
      ROUND(SUM(transaction_qty * unit_price),0) AS Total_Sales,
      EXTRACT(MONTH FROM transaction_date) as Month_Num
FROM coffee_shop_sales GROUP BY Month_Num;
 
-- Total_sales, Total_quantity, Total_orders
SELECT 
   ROUND(SUM(unit_price*transaction_qty),2)  AS Total_sales,
   ROUND(SUM(transaction_qty),2) AS total_quanty,
   ROUND(COUNT(transaction_id),2) AS total_orders
FROM coffee_shop_sales GROUP BY transaction_date;

-- Total sales by store location
SELECT
     store_location,
     ROUND(SUM(unit_price*transaction_qty),2) AS Total_sales,
     MONTH(transaction_date) AS Month_Num
FROM coffee_shop_sales
      GROUP BY store_location, Month_Num
      ORDER BY  Total_sales DESC;
      
-- Sales Analysis by Weekdays and Weekends by Month
SELECT CASE 
	 WHEN DATE_FORMAT(transaction_date,"%W") IN ("Sunday","Saturday") THEN 'weekends'
	 ELSE 'weekdays'
     END AS day_type,
     ROUND(SUM(unit_price*transaction_qty),1) AS Total_sales
FROM coffee_shop_sales
	 WHERE MONTH(transaction_date) = 5
     GROUP BY day_type;
  
--  TOTAL SALES FOR MOM %
SELECT
      Current_sales,
      LAG(Current_sales) OVER( ORDER BY Month_Num) AS Previous_month_sales,
      Month_Num,
      CONCAT(ROUND((Current_sales-LAG(Current_sales) OVER( ORDER BY Month_Num))/LAG(Current_sales) OVER( ORDER BY Month_Num) *100,2),"%") AS MOM_Percent_Increase
FROM
(
SELECT
      ROUND(SUM(transaction_qty * unit_price),0) AS Current_sales,
      EXTRACT(MONTH FROM transaction_date) AS Month_Num
 FROM coffee_shop_sales GROUP BY month_num) AS t;

-- TOTAL ORDERS FOR MOM %
SELECT
      Total_order,
      LAG(Total_order) OVER( ORDER BY Month_Num) AS Prev_month_Total_orders,
      Month_Num,
      CONCAT(ROUND((Total_order-LAG(Total_order) OVER( ORDER BY Month_Num))/LAG(Total_order) OVER( ORDER BY Month_Num) *100,2),"%") AS MOM_per_Incrs_Orders
FROM
(
SELECT
	COUNT(transaction_id) AS Total_order,
   MONTH (transaction_date) AS Month_Num
 FROM coffee_shop_sales GROUP BY Month_Num) AS t;

-- TOTAL QUANTITY SOLD MOM %
 SELECT
      Total_quanty,
      LAG(Total_quanty) OVER( ORDER BY Month_Num) AS Previous_month_Total_Quantity,
      Month_Num,
      CONCAT(ROUND((Total_quanty-LAG(Total_quanty) OVER( ORDER BY Month_Num))/LAG(Total_quanty) OVER( ORDER BY Month_Num) *100,2),"%") AS MOM_Percent_Increase
FROM
(
SELECT
      SUM(transaction_qty) AS Total_quanty,
      MONTH(transaction_date) AS Month_Num
 FROM coffee_shop_sales GROUP BY Month_num) AS t;
  
-- Total sales by store location
SELECT
     store_location,
     ROUND(SUM(unit_price*transaction_qty),2) AS Total_sales,
     MONTH(transaction_date) AS Month_Num
FROM coffee_shop_sales
      GROUP BY store_location, Month_Num
      ORDER BY  Total_sales DESC;
         
-- Sales Analysis by Weekdays and Weekends by Month  
SELECT CASE 
	 WHEN DATE_FORMAT(transaction_date,"%W") IN ("Sunday","Saturday") THEN 'weekends'
	 ELSE 'weekdays'
     END AS day_type,
     ROUND(SUM(unit_price*transaction_qty),1) AS Total_sales
FROM coffee_shop_sales
	 WHERE MONTH(transaction_date) = 5
     GROUP BY day_type;
  
-- Average Sales By Month   
SELECT 
     ROUND(avg(Total_sales),2) as Avg_sales, Month_Num
FROM
(
SELECT SUM(transaction_qty*unit_price) AS Total_sales,
      MONTH(transaction_date) AS Month_Num,
      transaction_date
FROM coffee_shop_sales GROUP BY transaction_date, Month_Num)AS t1 GROUP BY Month_Num;
  
-- Daily Sales for the particular month selected 
SELECT
	 DAY(transaction_date) AS day_of_month,
	 SUM(transaction_qty*unit_price) AS Total_sales
FROM coffee_shop_sales
     WHERE MONTH(transaction_date)=5
     GROUP BY day_of_month
     ORDER BY day_of_month;

-- Daily Sales analysis with average line
SELECT Day_of_month,Total_sales,
   CASE
   WHEN Total_sales> Avg_sales THEN 'Above_Average'
   WHEN Total_sales<Avg_sales  THEN 'Below_Average'
ELSE 'Average'
END AS sales_status
FROM 
(
 SELECT 
      SUM(transaction_qty*unit_price) AS Total_sales,
	  DAY(transaction_date) AS Day_of_month,
	  AVG(SUM(transaction_qty*unit_price)) OVER() AS Avg_sales
FROM coffee_shop_sales
        WHERE MONTH(transaction_date)=5
        GROUP BY DAY(transaction_date)) AS t1;
 
-- Sales analysis by product category
SELECT 
	 product_category,
	 ROUND(SUM(unit_price*transaction_qty),2) AS Total_sales
FROM coffee_shop_sales
       WHERE MONTH(transaction_date)=5
       GROUP BY product_category
       ORDER BY Total_sales DESC;
       
-- TOP 10 PRODUCTS BY SALES              
SELECT 
      product_type,
	  ROUND(SUM(unit_price*transaction_qty)/1000,2) AS Total_sales
FROM coffee_shop_sales
       WHERE MONTH(transaction_date)=5
       GROUP BY product_type
       ORDER BY Total_sales DESC
       LIMIT 10;
       
-- SALES BY PRODUCT FOR TOP 10
SELECT 
	 product_type,
	 ROUND(SUM(unit_price*transaction_qty)/1000,2) AS Total_sales
FROM coffee_shop_sales
	 WHERE MONTH(transaction_date)=5 AND product_category='coffee'
	 GROUP BY product_type
	 ORDER BY total_sales DESC
	 LIMIT 10;       
            
  -- Sales, Orders and Quantity Sold per HOUR Based on the selected Month & week 
  SELECT 
        SUM(unit_price*transaction_qty) AS Total_sales , 
	    SUM(transaction_qty) AS Total_qty_sold,
	    COUNT(*) AS total_orders,
	    MONTH(TRANSACTION_DATE) AS Month_num,
        DAYOFWEEK(transaction_date) AS Week_Num,
	    HOUR(transaction_time) AS 	Date_time
  FROM  coffee_shop_sales
  WHERE MONTH(transaction_date)=5 AND  
		DAYOFWEEK(transaction_date)=2
        GROUP BY Month_Num, Week_Num, Date_time
        ORDER BY Date_time;
 
  -- Total_sales by Day of Week by Month
 SELECT case
      WHEN DAYOFWEEK(transaction_date) = 1 THEN  'Sunday'
	  WHEN DAYOFWEEK(transaction_date) = 2 THEN  'Monday'
      WHEN DAYOFWEEK(transaction_date) = 3 THEN  'Tueday'
      WHEN DAYOFWEEK(transaction_date) = 4 THEN  'Wednesday'
	  WHEN DAYOFWEEK(transaction_date) = 5 THEN  'Thursday'
	  WHEN DAYOFWEEK(transaction_date) = 6 THEN  'Friday'
      WHEN DAYOFWEEK(transaction_date) = 7 THEN  'Saturday'
END AS Day_of_week,
     ROUND(SUM(unit_price*transaction_qty),0) AS total_sales
FROM coffee_shop_sales 
     WHERE MONTH(transaction_date) =5
     GROUP BY  Day_of_week;
  
