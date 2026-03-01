-- 1 What are the total sales and total boxes shipped across the entire dataset? 
select sum(Amount) as total_sales,sum(Boxes_Shipped) as total_boxes_shipped
from [Chocolate_Sales - Chocolate_Sales]

--2 What are total sales grouped by country?  
select Country , sum(Amount) as total_sales from [Chocolate_Sales - Chocolate_Sales]
group by Country
order by total_sales desc
 
--3 What are total sales grouped by sales person?  
select Sales_Person , sum(Amount) as total_sales from [Chocolate_Sales - Chocolate_Sales]
group by Sales_Person
order by total_sales desc

--4 What are total sales grouped by product? 
select Product , sum(Amount) as total_sales from [Chocolate_Sales - Chocolate_Sales]
group by Product
order by total_sales desc

--5 What is the monthly sales trend (year and month breakdown)? 
select year(Date) as year , month(Date) as month , sum(Amount) as total_sales
from [Chocolate_Sales - Chocolate_Sales]
group by year(Date) , month(Date)
order by total_sales desc

--6 What is the average revenue per box?  
select sum(Amount) / sum(Boxes_Shipped) as average_revenue_per_box
from [Chocolate_Sales - Chocolate_Sales] 

--7 What are the top 5 products by total sales?  
select top 5 Product , avg(Amount) as avg_sales from [Chocolate_Sales - Chocolate_Sales] 
group by Product
order by avg_sales desc

--8 What is the yearly total sales and year-over-year comparison?
select year(Date) as year , sum(Amount) as total_sales 
from [Chocolate_Sales - Chocolate_Sales]
group by year(Date)

--9 What percentage of total revenue does each country contribute? 
select Country , sum(Amount) as total_sales , sum(Amount) *100 / sum(sum(Amount)) OVER () AS Revenue_Percentage
from [Chocolate_Sales - Chocolate_Sales]
group by Country
order by Revenue_Percentage DESC;

--10 What is the quarterly sales performance by year?
select year(Date) as year , datepart(Quarter,Date) as quarter ,sum(Amount) as total_sales
from [Chocolate_Sales - Chocolate_Sales]
group by Year(Date), datepart(Quarter,Date)
order by Year, quarter;
