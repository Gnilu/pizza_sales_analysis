SELECT * FROM pizza_sales

--1 Total Revenue --
SELECT SUM(total_price) AS Total_Revenue FROM pizza_sales

--2 Average order value--
SELECT SUM(total_price) / COUNT(DISTINCT order_id) AS Avg_Order_Value FROM pizza_sales  

--3 Total pizza sold--
SELECT SUM(quantity) AS Total_Pizza_Sold FROM pizza_sales

--4. Total Orders--
SELECT COUNT(DISTINCT order_id) AS Total_Orders FROM pizza_sales

--5. Average Pizza Per Orders--
SELECT CAST(CAST(SUM(quantity) AS DECIMAL(10,2)) / CAST(COUNT(DISTINCT order_id) AS DECIMAL(10,2)) AS DECIMAL(10,2)) AS Avg_Pizzas_Per_Order FROM pizza_sales

--6. Daily trends of Orders--
SELECT DATENAME(DW, order_date) AS order_day, 
COUNT(DISTINCT order_id) AS Total_orders
FROM pizza_sales
GROUP BY DATENAME(DW, order_date)

--7. Hourly trends of orders
SELECT DATEPART(HOUR, order_time) AS order_hours, 
COUNT(DISTINCT order_id) AS Total_orders
FROM pizza_sales
GROUP BY DATEPART(HOUR, order_time)
ORDER BY DATEPART(HOUR, order_time)

--8. Percentage of sales by pizza category
SELECT pizza_category, SUM(total_price) AS Total_Sales, SUM(total_price) * 100 /
(SELECT SUM(total_price) FROM pizza_sales WHERE MONTH(order_date) = 1) AS Percentage_total_sales
FROM pizza_sales
WHERE MONTH(order_date) = 1
GROUP BY pizza_category

--9. Percentage of sales by pizza size
SELECT pizza_size, 
CAST(SUM(total_price) AS DECIMAL(10,2)) AS Total_Sales, 
CAST(SUM(total_price) * 100 /
(SELECT SUM(total_price) FROM pizza_sales WHERE DATEPART(QUARTER, order_date) = 1) AS DECIMAL(10,2)) AS Perce_total_sales_by_size
FROM pizza_sales
WHERE DATEPART(QUARTER, order_date) = 1
GROUP BY pizza_size
ORDER BY Perce_total_sales_by_size DESC

--10. Total pizza sold by pizza category
SELECT pizza_category, SUM(quantity) AS Total_pizzas_sold
FROM pizza_sales
GROUP BY pizza_category

--11. Top 5 best seller
SELECT TOP 5 pizza_name, SUM(quantity) AS Total_pizzas_sold
FROM pizza_sales
GROUP BY pizza_name
ORDER BY SUM(quantity) DESC

--12. bottom 5 seller
SELECT TOP 5 pizza_name, SUM(quantity) AS Total_pizzas_sold
FROM pizza_sales
GROUP BY pizza_name
ORDER BY SUM(quantity) ASC

--For 1ST Month
SELECT TOP 5 pizza_name, SUM(quantity) AS Total_pizzas_sold
FROM pizza_sales
WHERE MONTH(order_date) = 1
GROUP BY pizza_name
ORDER BY SUM(quantity) ASC