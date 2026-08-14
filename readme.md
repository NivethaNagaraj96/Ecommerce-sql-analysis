Ecommerce SQL Analysis
 
Project Overview
 
This project analyzes ecommerce customer and order data using SQL.
 
The main goal is to answer business questions such as:
 
- Who are the top customers?
- What is the monthly revenue?
- Which products are returned?
- What are the sales by category?
- How are customers ranked based on spending?
 
Database
 
The project uses a MySQL database called:
 
"ecommerce_db"
 
Tables
 
1. Customers
 
The Customers table contains:
 
- customer_id
- customer_name
- email
- city
 
2. Orders
 
The Orders table contains:
 
- order_id
- customer_id
- order_date
- product_name
- category
- quantity
- amount
- status
 
SQL Concepts Used
 
This project demonstrates:
 
- SELECT
- JOIN
- GROUP BY
- ORDER BY
- Aggregate functions such as SUM() and COUNT()
- Date functions
- Window functions
- RANK()
 
Business Questions
 
Top Customers
 
Find customers who have spent the most money.
 
Monthly Revenue
 
Calculate total revenue for each month.
 
Product Returns
 
Identify products that have been returned and calculate the returned amount.
 
Category Sales
 
Calculate total sales for each product category.
 
Customer Ranking
 
Rank customers based on their total spending.
 
Project Files
 
- "ecommerce.sql" — Database creation, sample data and SQL queries
- "README.md" — Project documentation
- "report.md" — Analysis results and conclusions
- "schema.png" — Database schema diagram
 
Tools Used
 
- MySQL
- MySQL Workbench
- VS Code
- GitHub
 
Conclusion
 
This project demonstrates how SQL can be used to analyze ecommerce data and answer common business questions related to customers, revenue, sales and product returns.