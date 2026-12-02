# Coffee-Sales-Trend-Analysis-Dashboard-PowerBI+SQL

# Table of Contents 
1. Project Background
2. Problem Statement
3. Dataset Structure
4. [SQL Analysis](https://github.com/sriramtavva/Coffee-Sales-Trend-Analysis-Dashboard-PowerBI-/blob/main/SQL_Analysis.sql) 
5. Insights and Analysis  
7. [Power BI Dashboard](https://app.powerbi.com/groups/me/reports/eed326f5-9a88-4bce-815a-6a68df355f84/905b54a5406f43b138ea?experience=power-bi)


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
[FULL_SQL Analysis(code)](https://github.com/sriramtavva/Coffee-Sales-Trend-Analysis-Dashboard-PowerBI-/blob/main/SQL_Analysis.sql)

### 1) Data Cleaning
<img width="1262" height="396" alt="image" src="https://github.com/user-attachments/assets/a2653d12-987e-42c1-a675-a6612be6473c" />

Result:

<img width="450" height="283" alt="image" src="https://github.com/user-attachments/assets/412cb8dc-e0c5-4930-9446-dac76aa4d0ea" />

### 2) Total_sales, Total_quantity, Total_orders
<img width="1347" height="131" alt="image" src="https://github.com/user-attachments/assets/7441985d-cd78-4cc8-8799-cdd922259368" />

Result:

<img width="321" height="285" alt="image" src="https://github.com/user-attachments/assets/1128d0f4-0ab6-401a-9352-8891a5e8d5e9" />


### 3) Total sales by store location
<img width="1237" height="180" alt="image" src="https://github.com/user-attachments/assets/0a9b2e4b-d04a-45a0-8bf2-458f017bf1b5" />

Result:

<img width="342" height="290" alt="image" src="https://github.com/user-attachments/assets/517cbecf-8446-4243-9bf2-8e0b534cc06a" />

### 4) Sales Analysis by Weekdays and Weekends by Month
<img width="1252" height="210" alt="image" src="https://github.com/user-attachments/assets/cae1dd4d-cdc3-493f-a225-2b1057fe8c78" />

Result:

<img width="216" height="80" alt="image" src="https://github.com/user-attachments/assets/547aca71-faae-4692-96bc-0cd26978ec7a" />

### 5) Total sales for MOM%
<img width="1350" height="276" alt="image" src="https://github.com/user-attachments/assets/5383a307-a92b-4dcb-9950-49b227005ab5" />

Results:

<img width="553" height="167" alt="image" src="https://github.com/user-attachments/assets/4143550b-5ea0-4c0c-b32a-05ec59d41137" />

### 6) Total orders for MOM %
<img width="1416" height="292" alt="image" src="https://github.com/user-attachments/assets/da83bfee-f73b-456f-b398-e1de49a4ae30" />

Results:

<img width="572" height="161" alt="image" src="https://github.com/user-attachments/assets/6373310e-dc6e-446b-866b-5aaaa1291763" />

### 7) TOTAL QUANTITY SOLD MOM %
<img width="1362" height="272" alt="image" src="https://github.com/user-attachments/assets/9300c5e6-7c5e-418d-a70d-82ab20fca3e1" />

Result:

<img width="612" height="157" alt="image" src="https://github.com/user-attachments/assets/67c62d78-28a5-4c76-a67e-b1ac25dc2d9a" />

### 8) Daily Sales for the selected month
<img width="1317" height="217" alt="image" src="https://github.com/user-attachments/assets/43011f72-028e-4c51-9a13-65984ee8ce23" />

Result:

<img width="291" height="280" alt="image" src="https://github.com/user-attachments/assets/bc358ede-b7be-473d-a5b6-66aa06aaf99e" />

### 9) Daily Sales analysis with average line
<img width="1227" height="381" alt="image" src="https://github.com/user-attachments/assets/8ad66037-f480-47db-9c3f-fb0143862fb4" />

Result:

<img width="402" height="282" alt="image" src="https://github.com/user-attachments/assets/114309e1-9fd5-4c9a-9661-82e4e1aef11d" />

### 10) Sales analysis by product category
<img width="1260" height="192" alt="image" src="https://github.com/user-attachments/assets/f9bab18c-3f38-4e6f-8124-be6de267a335" />

Result:

<img width="262" height="227" alt="image" src="https://github.com/user-attachments/assets/f5072adb-55e2-4fbe-80b9-9c2d400c3e0f" />

### 11) Top 10 Products by Sales
<img width="1197" height="203" alt="image" src="https://github.com/user-attachments/assets/053c9c0b-db49-4013-acb5-b5c729301a8c" />

Result:

<img width="287" height="255" alt="image" src="https://github.com/user-attachments/assets/08fab721-3250-4923-9a2e-ec61ee7d382e" />

### 12) Sales by products for top 10 
<img width="1377" height="212" alt="image" src="https://github.com/user-attachments/assets/313212b6-27c8-4f36-97c2-815e29e724cc" />

Result:

<img width="290" height="145" alt="image" src="https://github.com/user-attachments/assets/6aa55906-02a9-4f0d-a876-2aa0c4a3f276" />

### 13) Sales, Orders, and Quantity Sold per HOUR Based on the selected Month & week
<img width="1276" height="297" alt="image" src="https://github.com/user-attachments/assets/93d81a6d-bbee-4459-b015-3bca83a87a08" />

Result:

<img width="651" height="282" alt="image" src="https://github.com/user-attachments/assets/c0c79243-2ed1-4071-8c2e-12f5278a3bb5" />

### 14) Total Sales by Day of Week by Month
<img width="1217" height="335" alt="image" src="https://github.com/user-attachments/assets/7d19c614-edb9-43fc-aab6-0ed9b78dbb67" />

Result:

<img width="233" height="195" alt="image" src="https://github.com/user-attachments/assets/c3df538b-3161-4e2b-8f34-e49def911274" />

# Insights and Analysis

### Detailed Sales Insights
1. Sales by Month and Location:
   - June: Highest revenue ($166K).
   - January: Lowest revenue, potential for seasonal promotions.
   - Barista Espresso is on top with  $91.41K in sales, followed by Brewed chai tea at $77.08K 

3. Customer preference:
   - Peak Hour: 10 AM.
   - Lowest sales hour: 8 PM.
   - Popular Coffee Type at 10 AM is Gourmet Brewed Coffee with $ 21 K.   

### Findings 
1. Total sales: $699K from 149K orders and a quantity 214470.
2. Highest revenue Month: June ($166K sales), due to an increase in summer foot traffic.
3. Top Store location: Hell's Kitchen $237K revenue.
4. Top Product Type: Barista Espresso $91.41K sales.
5. Top Popular Categories: Coffee on top with $64.79K, followed by Tea $46.24K and Bakery items $19.25K.


# Power BI Dashboard
### Coffee Sales Analysis
<img width="1537" height="867" alt="Coffee Sales Analysis" src="https://github.com/user-attachments/assets/08bf1ff1-74e8-4757-ac55-cbd8c94c2415" />

### Coffee Trend Analysis
<img width="1532" height="862" alt="Coffee Trend Analysis" src="https://github.com/user-attachments/assets/fc652bcf-ed2e-48c8-b827-50e1c0f4cadd" />
 






































  
 
 
 

        
  
   
   
















