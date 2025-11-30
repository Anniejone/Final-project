create database sales;
use sales;

SELECT COUNT(*) FROM retail_sales;

-- Total Revenue

select sum(quantity*price)as total_revenue from retail_sales;

-- Top 10 Countries by Revenue

select country, sum(quantity*price) as revenue
from retail_sales
group by country
order by revenue desc
limit 10;

-- Top 10 Best-Selling Products

select  Description, sum(quantity) as  total_units, sum(quantity*price) as revenue 
from retail_sales
group by description
order by revenue desc
limit 10;

-- // --

SELECT InvoiceDate 
FROM retail_sales 
LIMIT 10;

DESC retail_sales;

UPDATE retail_sales
SET InvoiceDate = STR_TO_DATE(InvoiceDate, '%d-%m-%Y');

ALTER TABLE retail_sales
MODIFY InvoiceDate DATE;

-- // --
-- Monthly Sales Trend

select date_format(invoicedate, '%y,%m' ) as month,  sum(quantity*price) as revenue
from retail_sales
group by month
order by month desc;

-- Top customers

select  `Customer ID`,sum(quantity*price) as total_spend
from retail_sales
group by `Customer ID`
order by total_spend desc
limit 10;

-- Average Order Value

select  (sum(quantity*price)/count(distinct invoice)) as aov
from retail_sales;

-- aov by country

select country, avg(quantity) as avgqty
from retail_sales
group by country;

-- Find Negative or Return Sales

select* from 
retail_sales
where quantity <0;

