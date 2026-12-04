-- Switch to your database
USE SalesDB;
GO

-- =======================================
-- Task
-- =======================================

-- SELECT
-- o.OrderID ,
-- o.Sales ,
-- c.FirstName as CustomerFirstName ,
-- c.LastName as CustomerLastName ,
-- p.Product as ProductName ,
-- p.Price ,
-- e.FirstName as EmployeeFirstName ,
-- e.LastName as EmployeeLastName
-- FROM Sales.Orders as o
-- LEFT JOIN Sales.Customers as c ON o.CustomerID = c.CustomerID
-- LEFT JOIN Sales.Products as p on o.ProductID = p.ProductID
-- LEFT JOIN Sales.Employees as e on o.SalesPersonID = e.EmployeeID

-- ===============================================================
-- SET OPERATORS
-- ===============================================================

-- =======================================
-- UNION
-- =======================================

-- SELECT FirstName, LastName from Sales.Customers

-- UNION

-- SELECT FirstName, LastName from Sales.Employees

-- =======================================
-- UNION ALL
-- =======================================

-- SELECT FirstName, LastName from Sales.Customers

-- UNION ALL

-- SELECT FirstName, LastName from Sales.Employees

-- =======================================
-- EXCEPT
-- =======================================

-- SELECT FirstName, LastName from Sales.Customers

-- EXCEPT

-- SELECT FirstName, LastName from Sales.Employees

-- =======================================
-- INTERSECT
-- =======================================

-- SELECT FirstName, LastName from Sales.Employees

-- INTERSECT

-- SELECT FirstName, LastName from Sales.Customers

-- =======================================
-- TASKS
-- =======================================

-- SELECT
-- 'Orders' AS SourceTable
--     ,[OrderID]
--     ,[ProductID]
--     ,[CustomerID]
--     ,[SalesPersonID]
--     ,[OrderDate]
--     ,[ShipDate]
--     ,[OrderStatus]
--     ,[ShipAddress]
--     ,[BillAddress]
--     ,[Quantity]
--     ,[Sales]
--     ,[CreationTime]
--     from Sales.Orders

-- UNION

-- SELECT
-- 'OrdersArchive' AS SourceTable
--     ,[OrderID]
--     ,[ProductID]
--     ,[CustomerID]
--     ,[SalesPersonID]
--     ,[OrderDate]
--     ,[ShipDate]
--     ,[OrderStatus]
--     ,[ShipAddress]
--     ,[BillAddress]
--     ,[Quantity]
--     ,[Sales]
--     ,[CreationTime]
--     from Sales.OrdersArchive

--     ORDER BY OrderID

-- =======================================

-- =======================================
-- SQL FUNCTIONS
-- =======================================

-- SINGLE ROW FUNCTIONS (ROW LEVEL CALCULATIONS)

-- =================STRING FUNCTIONS========================

-- 1: CONCAT = Concatenate two or more strings into one string

-- Select FirstName, country, CONCAT(FirstName, ' ' ,Country) AS name_country  from Sales.Customers
-- SELECT FirstName, country , CONCAT (FirstName, ' ' , Country) AS name_country from Sales.Customers

-- 2: UPPER = Convert a string to uppercase

-- SELECT FirstName, country, CONCAT(FirstName , ' ' , Country) AS name_country, UPPER(FirstName) AS Upper_FirstName
-- from Sales.Customers
-- SELECT FirstName , Country , UPPER(FirstName) AS UPPER_NAMES FROM Sales.Customers

-- 3: LOWER = Convert a string to lowercase

-- SELECT FirstName , country , CONCAT(FirstName, ' ' , country) AS name_country, LOWER(FirstName) as Lower_FirstName
-- , UPPER(FirstName) AS Upper_FirstName from Sales.Customers
-- SELECT FirstName , Country , LOWER(FirstName) AS LOWER from Sales.Customers

-- 4: TRIM = Remove leading and trailing spaces from a string

-- SELECT FirstName,
-- LEN(FirstName) AS len_name,
-- LEN(TRIM(FirstName)) AS len_trim_name,
-- LEN(FirstName) - LEN(TRIM(FirstName)) AS len_diff
-- from Sales.Customers
-- WHERE LEN(FirstName) != LEN(TRIM(FirstName))
-- WHERE FirstName != TRIM(FirstName)

-- 5: REPLACE = Replace specific characters with a new characters
-- SELECT '123-456' as PHONE,
-- replace('123-456' , '-' , '/') AS Replace_phone

-- SELECT 'sql.txt' as old_file,
-- replace('sql.txt' , '.txt' , '.csv') AS new_file

-- SELECT 'Macbook' as old_name,
-- replace('Macbook' , 'book' , ' pro') as new_name

-- 6: LEN = Counts how many characters
-- SELECT
-- FirstName,
-- LEN(FirstName) AS len_name
-- from Sales.Customers
-- SELECT FirstName, LEN(FirstName) AS len_name from Sales.Customers where LEN(FirstName) = 4

-- 7: LEFT = Extract specific number of characters from the start
-- SELECT
-- FirstName,
-- LEFT(FirstName, 3) AS Left_ones
-- from Sales.Customers

-- 8: RIGHT = Extract specific number of characters from the end
-- SELECT
-- FirstName,
-- RIGHT(FirstName, 3) AS Right_ones
-- from Sales.Customers

-- 9: SUBSTRING = Extract a part of String from a specific position
-- SELECT FirstName, SUBSTRING(FirstName , 3, LEN(FirstName)) AS Substring_name from Sales.Customers

-- =================NUMERIC FUNCTIONS========================

-- select 3.516, ROUND(3.516, 2) AS round_2
-- SELECT 3.516, ROUND(3.516,1) AS round_1
-- SELECT 3.516, ROUND(3.516, 0) AS ROUND_0

-- ABS = ABSOLUTE VALUE which means it will convert negative numbers to positive numbers
-- and if no. is in positive then nothing changes
-- select -10, ABS(-10), ABS(10)

-- select -11, ABS(-11)

-- ====================================================================================


-- =================DATE & TIME FUNCTIONS========================

-- SELECT OrderID, OrderDate, ShipDate , CreationTime from Sales.Orders

-- SELECT OrderID, CreationTime, '2003-03-15' HardCoded from Sales.Orders

-- SELECT OrderID , CreationTime, GetDate() Today from Sales.Orders

-- =======================================
-- 1) PART EXTRACTION FUNCTIONS => {Day, Month, Year, DateName, DatePart, DateTrunc, EOMONTH}
-- =======================================

-- * Day() = Extracts the day from a date
-- * Month() = Extracts the month from a date
-- * Year() = Extracts the year from a date
-- SELECT OrderID, CreationTime, YEAR(CreationTime) Year, Month(CreationTime) Month, DAY(CreationTime) Day from Sales.Orders

-- * DatePart() = Extracts a specific part of a date as a number
-- SELECT OrderID, CreationTime, DatePart(year, CreationTime) Year_Part, DatePart(month, CreationTime) Month_Part,
-- DatePart(day, CreationTime) Day_Part, DatePart(hour, CreationTime) Hours_Part, DatePart(quarter, CreationTime)
-- Quarter_Part, DatePart(weekday , CreationTime) Weekday_Part, DatePart(week, CreationTime) Week_Part from Sales.Orders

-- * DateName() = Returns the name of a specific part of a date.
-- SELECT OrderID, CreationTime, DateName(month, CreationTime) Month_Name, DateName(weekday, CreationTime) Day_Name from Sales.Orders

-- * DateTrunc() = Truncates a date to the specified part.
-- SELECT OrderID, CreationTime, DateTrunc(minute , CreationTime) as Trunc_Minutes,
-- DateTrunc(day, CreationTime) as Trunc_Day from Sales.Orders

-- SELECT DateTrunc(month, CreationTime) CreationTime, COUNT(*) FROM Sales.Orders group by DateTrunc(month, CreationTime)

-- * EOMONTH() = Returns the last day of the month
-- SELECT OrderID, CreationTime, EOMonth(CreationTime) EndofMonth,
-- CAST(DATETRUNC (month, CreationTime)as date) as start_of_month from Sales.Orders

-- SELECT OrderID, CreationTime, EOMonth(CreationTime) EndofMonth,
-- Cast(DateTrunc(month, CreationTime) as date) as start_of_month from Sales.Orders

-- How many Orders were placed each year?
-- SELECT YEAR(OrderDate), COUNT(*) Number_of_Orders from Sales.Orders group by YEAR(OrderDate)

-- How many Orders were placed each month?
-- SELECT DateName(month, OrderDate) Month_Name, COUNT(*) Number_of_Orders from Sales.Orders group by DateName(month, OrderDate)

-- Show all orders placed in February ?
-- SELECT * from Sales.Orders where MONTH(OrderDate) = 2

-- =======================================
-- 2) Format & Casting Functions => {CAST, CONVERT, FORMAT}
-- =======================================

-- SELECT OrderID, CreationTime ,FORMAT(CreationTime, 'MM-dd-yyyy') USA_FORMAT, FORMAT(CreationTime, 'dd-MM-yyyy') EUROPEAN_FORMAT,
-- FORMAT(CreationTime, 'dd') dd, FORMAT(CreationTime, 'ddd') ddd, FORMAT(CreationTime, 'dddd') dddd,
-- FORMAT(CreationTime, 'MM') MM, FORMAT(CreationTime, 'MMM') MMM, FORMAT(CreationTime, 'MMMM') MMMM
-- from Sales.Orders

-- Show CreationTime using the following format : Day Wed Jan Q1 2025 12:34:56 PM
-- SELECT OrderID, CreationTime,'Day' + FORMAT(CreationTime, 'ddd MMM') + ' Q' + DateName(quarter, CreationTime) + ' ' +
-- FORMAT(CreationTime, 'yyyy hh:mm:ss tt') as Required_format from Sales.Orders

-- SELECT ORDERID, CreationTime, 'Day' + Format(CreationTime, 'ddd MMM') + 'Q' + DateName(quarter, CreationTime) + ' ' +
-- Format(CreationTime, 'yyyy hh:mm:ss tt') as Format from Sales.Orders

-- SELECT FORMAT(OrderDate, 'MMM yy') OrderDate, count(*) from Sales.Orders GROUP BY FORMAT(OrderDate , 'MMM yy')

-- * CONVERT() = Convert a date or time value to a different data type & formats the value
-- SELECT CONVERT(INT, '123') AS [String to Int CONVERT],
-- CONVERT(Date, '2025-02-22') AS [String to Date CONVERT],
-- CONVERT(Date, CreationTime) AS [DateTime to Date CONVERT] from Sales.Orders

-- SELECT
-- CreationTime,
-- CONVERT(Date, CreationTime) AS [DateTime to Date CONVERT],
-- CONVERT(VARCHAR, CreationTime, 32) AS [USD Std. Style:32],
-- CONVERT(VARCHAR, CreationTime, 103) AS [UK Format:103] from Sales.Orders

-- * CAST() = Convert a value to a specified data type.

-- SELECT CAST('123' AS INT) AS [STRING TO INT],
-- CAST(123 AS VARCHAR) AS [INT TO STRING],
-- CAST('2025-02-12' AS Date) AS [String to Date],
-- CAST('2025-03-22' AS DateTime) AS [String to DateTime],
-- CreationTime,
-- CAST(CreationTime AS Date) AS [DateTime to Date]
-- from Sales.Orders

-- =======================================
-- 3) CALCULATIONS FUNCTIONS => {DATEADD, DATEDIFF}
-- =======================================

-- * DATEADD() = Adds or Subtract a specific time interval to\from a date.

-- SELECT ORDERID , ORDERDATE, DATEADD (Day , 2 , ORDERDATE)AS ADD_2_DAYS,
-- DateAdd(month, 2 , OrderDate) As ADD_2_MONTHS,
-- DateAdd(year , -2 , OrderDate) AS SUBTRACT_2_YEARS
-- from Sales.Orders