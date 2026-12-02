# Coffee-Sales-Trend-Analysis-Dashboard-PowerBI+SQL

# Table of Contents
1. Project Background
2. Problem Statement
3. Dataset Structure
4. SQL Analysis 
5. Insights and Analysis  
6. Recommendations
7. Power BI Dashboard


# Project Background
The dataset contains 149,116 transaction records, including timestamps, store locations, and product-level details. This project aims to analyze sales performance, identify trends and patterns, and generate actionable insights to support data-driven business decisions.

Identify transaction trends, popular products, and customer preferences.
Analyze and compare sales performance across three NYC store locations
Recommend actionable improvements to boost operational efficiency and customer experience.
This dashboard presents key sales metrics such as Total Sales, Total Orders, and quantity also compares product performance across locations.

# Problem Statement 
### KPI's Requirments
 1. Calculate monthly total sales, track MoM growth or decline, and compare selected month sales with the previous month's sales
 2. Calculate monthly total orders, track MoM growth or decline in the number of orders, and compare selected month orders with the previous month's orders   
 3. Calculate total quantity sold each month, determine MOM growth or decline in the quantity sold, and compare the selected month's quantity sold with the previous month's quantity sold
 4. Compare weekday and weekend sales performance to identify differences in customer purchasing patterns
### Charts Requirements
1. Implement a calendar map filter that dynamically adjusts based on the selected month slicer
2. Implement tooltips to display Total sales, quantity sold, and Total orders metrics on the visual
3. Visualize total sales by location with MoM increase or decrease based on the filter selections
4. Visualize daily sales for the selected month using a line chart by highlighting bars exceeding or falling below average sales to identify exceptional sales days
5. Analyze sales by product category and type to identify their contributions to overall sales                
6. Visualize using a clustered bar chart by identifying the top 10 products based on sales volume
7. Use a heat map to visualize sales patterns by days and hours; also implement a tooltip to display metrics such as total Sales, total Orders, and quantity over a specific weekday and hour

# Dataset Structure
The dataset consists of a single table with 149,116 records detailing customer transactions. Fields including transaction_id, trasaction_date,trasaction_time store_location, product_type, product_category, Sales, unit_price and transaction_qty.

 # SQL Analysis
 ### Data Cleaning 
 <img width="605" height="420" alt="image" src="https://github.com/user-attachments/assets/bba2f9a3-f41e-47b8-8e36-0c53fed6ef4b" />

### 2) Total_sales,Total quanty,Total_orders
<img width="606" height="473" alt="image" src="https://github.com/user-attachments/assets/deef922e-f95a-4471-96cb-44db00959926" />

### 3) Total sales by store location
<img width="607" height="536" alt="image" src="https://github.com/user-attachments/assets/0da75fe8-402a-4972-9e59-1ded69de8cb3" />

### 4) Sales Analysis by Weekdays and Weekends by Month
<img width="830" height="348" alt="image" src="https://github.com/user-attachments/assets/34c81844-a64b-444f-9bdf-c1c340e6d347" />




        
  
   
   
















