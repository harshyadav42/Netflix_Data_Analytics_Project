SELECT TOP 5 * FROM Netflix

--How Many Total Customers Are There 
SELECT count(*) FROM Netflix 

--How Many Active Customers Are There
SELECT count(*) FROM Netflix 
WHERE Account_Status = 'Active'

--Show Customers By Subscription Plan 
SELECT Subscription_Plan,COUNT(Customer_Name) AS Customers
FROM Netflix
GROUP BY Subscription_Plan
ORDER BY Customers DESC;


--Total Revenue By Subscription_Plan
SELECT Subscription_Plan,SUM(Customer_Revenue) AS Revenue
FROM Netflix
GROUP BY Subscription_Plan
ORDER BY Revenue DESC;

--Show all the types of Genres
SELECT DISTINCT TRIM(Genre)
FROM Netflix;

--Show Popular Genres
SELECT TRIM(Genre),COUNT(*) as Views
FROM Netflix
GROUP BY TRIM(Genre)
ORDER BY Views DESC


--Show Device Usage
SELECT TRIM(Device),COUNT(*) AS Users
FROM Netflix
GROUP BY TRIM(Device)
ORDER BY Users DESC;

---Show the Average Watch Hours By Subscriotion Plan
SELECT Subscription_Plan,ROUND(AVG(Watch_Hours),2) AS Avg_Watch_Hours
FROM netflix
GROUP BY Subscription_Plan
ORDER BY Avg_Watch_Hours DESC;

--Show the Top 10 Customers By Revenue
SELECT TOP 10 Customer_Name,Customer_Revenue 
FROM Netflix
ORDER BY Customer_Revenue  DESC

---Movies vs TvShows
SELECT TRIM(Content_Type) AS Content_Type,COUNT(*) AS Total
FROM Netflix
GROUP BY TRIM(Content_Type)

---Show the Average Rating by Genre 
SELECT TRIM(Genre) AS Genre,ROUND(AVG(Avg_Rating),2) AS Avg_Rating
FROM Netflix 
GROUP BY TRIM(Genre)
ORDER BY Avg_Rating DESC;
