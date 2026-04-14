-- CREATE DATABASE Adventure_Works_DB;
use Adventure_Works_DB;

-- =============================================================Dim_Customers ===================================================================================================================================================================
-- Total Rows 18484

CREATE TABLE Dim_Customers (CustomerKey INT PRIMARY KEY ,GeographyKey INT, CustomerAlternateKey VARCHAR(200),Title VARCHAR(50), FirstName VARCHAR(50), MiddleName VARCHAR(50), 
LastName VARCHAR(50), NameStyle VARCHAR(30), BirthDate DATE, MaritalStatus VARCHAR(20), Suffix VARCHAR(20),Gender VARCHAR(50), EmailAddress VARCHAR(100),YearlyIncome INT,
TotalChildren INT,	NumberChildrenAtHome INT, EnglishEducation VARCHAR (200), SpanishEducation VARCHAR(100),FrenchEducation	VARCHAR(100), EnglishOccupation VARCHAR(100),
SpanishOccupation VARCHAR(100),FrenchOccupation	VARCHAR(100), HouseOwnerFlag INT,NumberCarsOwned INT , AddressLine1 VARCHAR(150), AddressLine2 VARCHAR(100),Phone VARCHAR(100),
DateFirstPurchase DATE,CommuteDistance VARCHAR(100));

 -- IF YOU GET ERROR : use this : SET GLOBAL local_infile = 1;  {Error Code: 3948. Loading local data is disabled; this must be enabled on both the client and server sides}
-- SHOW VARIABLES LIKE 'local_infile'; CHECKIING THE GLOBAL VARIBLE TURN ON or OFF

LOAD DATA LOCAL INFILE 'C:/Users/prave/OneDrive/SQL & Tableau Adventure/All Adventure Works Datasets in CSV/Dimcustomer.csv'
INTO TABLE Dim_Customers
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;

SELECT *
FROM Dim_Customers;
-- ------------------------------------------------------------ Dim_Productscategory-----------------------------------------------------------------------------------------------------
-- Total rows 4

CREATE TABLE Dim_Productscategory (
ProductCategoryKey INT PRIMARY KEY , ProductCategoryAlternateKey INT, EnglishProductCategoryName VARCHAR(50), SpanishProductCategoryName VARCHAR (50),
FrenchProductCategoryName VARCHAR (50));

LOAD DATA LOCAL INFILE "C:/Users/prave/OneDrive/SQL & Tableau Adventure/All Adventure Works Datasets in CSV/DimProductCategory.csv"
INTO TABLE Dim_Productscategory
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;
-- ------------------------------------------------------------ Dim_ProductsSubCategory-----------------------------------------------------------------------------------------------------
-- Total rows 37

CREATE TABLE Dim_ProductsSubCategory (ProductSubcategoryKey INT PRIMARY KEY, ProductSubcategoryAlternateKey	INT, EnglishProductSubcategoryName	VARCHAR(100),
SpanishProductSubcategoryName VARCHAR(100),	FrenchProductSubcategoryName VARCHAR(100),	ProductCategoryKey INT,
FOREIGN KEY (ProductCategoryKey) REFERENCES Dim_Productscategory(ProductCategoryKey));

LOAD DATA LOCAL INFILE "C:/Users/prave/OneDrive/SQL & Tableau Adventure/All Adventure Works Datasets in CSV/DimProductSubCategory.csv"
INTO TABLE Dim_ProductsSubCategory
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;


-- ------------------------------------------------------------ Dim_Products-----------------------------------------------------------------------------------------------------
-- Total Rows 606

CREATE TABLE Dim_Products (
ProductKey INT PRIMARY KEY, `Unit price` DECIMAL(18,4), ProductAlternateKey VARCHAR(100), ProductSubcategoryKey INT, WeightUnitMeasureCode VARCHAR(10), SizeUnitMeasureCode VARCHAR(10), 
EnglishProductName VARCHAR(200), SpanishProductName VARCHAR(200), FrenchProductName VARCHAR(200), StandardCost DECIMAL(18,4), FinishedGoodsFlag VARCHAR(50), Color VARCHAR(50), 
SafetyStockLevel INT, ReorderPoint INT, ListPrice DECIMAL(18,4), Size VARCHAR(50), SizeRange VARCHAR(50), Weight DECIMAL(10,2), DaysToManufacture INT, ProductLine VARCHAR(50), 
DealerPrice DECIMAL(18,4), Class VARCHAR(50), Style VARCHAR(50), ModelName VARCHAR(100), EnglishDescription LONGTEXT, FrenchDescription LONGTEXT, ChineseDescription LONGTEXT, ArabicDescription LONGTEXT, HebrewDescription LONGTEXT, 
ThaiDescription LONGTEXT, GermanDescription LONGTEXT, JapaneseDescription LONGTEXT, TurkishDescription LONGTEXT, StartDate DATE, EndDate DATE, Status VARCHAR(50),
FOREIGN KEY (ProductSubcategoryKey) REFERENCES Dim_ProductsSubCategory(ProductSubcategoryKey));


LOAD DATA LOCAL INFILE "C:/Users/prave/OneDrive/SQL & Tableau Adventure/All Adventure Works Datasets in CSV/DimProduct.csv"
INTO TABLE Dim_Products
FIELDS TERMINATED BY ',' ENCLOSED BY '"' LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(ProductKey, @vUnitPrice, ProductAlternateKey, @vSubKey, WeightUnitMeasureCode, SizeUnitMeasureCode, 
 EnglishProductName, SpanishProductName, FrenchProductName, @vStdCost, FinishedGoodsFlag, Color, 
 SafetyStockLevel, ReorderPoint, @vListPrice, Size, SizeRange, @vWeight, DaysToManufacture, ProductLine, 
 @vDealerPrice, Class, Style, ModelName, EnglishDescription, FrenchDescription, ChineseDescription, 
 ArabicDescription, HebrewDescription, ThaiDescription, GermanDescription, JapaneseDescription, 
 TurkishDescription, StartDate, @vEndDate, Status)
SET 
  `Unit price` = NULLIF(TRIM(@vUnitPrice), ''), ProductSubcategoryKey = NULLIF(TRIM(@vSubKey), ''), StandardCost = NULLIF(TRIM(@vStdCost), ''),
  ListPrice = NULLIF(TRIM(@vListPrice), ''), Weight = NULLIF(TRIM(@vWeight), ''), DealerPrice = NULLIF(TRIM(@vDealerPrice), ''), EndDate = NULLIF(TRIM(@vEndDate), '');

DESCRIBE Dim_Products;
-- ------------------------------------------------------------ Dim_Salesterritory-----------------------------------------------------------------------------------------------------
-- Total Rows 11

CREATE TABLE Dim_Salesterritory (SalesTerritoryKey INT PRIMARY KEY, SalesTerritoryAlternateKey INT, SalesTerritoryRegion VARCHAR(100), SalesTerritoryCountry VARCHAR (100),
SalesTerritoryGroup VARCHAR(100)
);

LOAD DATA LOCAL INFILE "C:/Users/prave/OneDrive/SQL & Tableau Adventure/All Adventure Works Datasets in CSV/DimSalesterritory.csv"
INTO TABLE Dim_Salesterritory
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;

-- ------------------------------------------------------------ Dim_Date-----------------------------------------------------------------------------------------------------
-- Total rows 3652


CREATE TABLE Dim_Date (DateKey INT PRIMARY KEY, FullDateAlternateKey DATE, DayNumberOfWeek INT,EnglishDayNameOfWeek VARCHAR(50),	SpanishDayNameOfWeek VARCHAR(50),
FrenchDayNameOfWeek VARCHAR(50),DayNumberOfMonth INT,DayNumberOfYear INT,WeekNumberOfYear INT,EnglishMonthName VARCHAR(50), SpanishMonthName VARCHAR(50),
FrenchMonthName VARCHAR(50),MonthNumberOfYear INT,CalendarQuarter INT, CalendarYear INT,CalendarSemester INT,FiscalQuarter INT,	
FiscalYear INT, FiscalSemester INT);

LOAD DATA LOCAL INFILE "C:/Users/prave/OneDrive/SQL & Tableau Adventure/All Adventure Works Datasets in CSV/DimDate.csv"
INTO TABLE Dim_Date
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;




-- ------------------------------------------1ND FACT TABLE ------------------------------------------------------------------------------------------------------------------
-- Total rows 5627

CREATE TABLE FactinternetSales
  (ProductKey INT, OrderDateKey INT, DueDateKey INT, ShipDateKey INT, CustomerKey INT,PromotionKey INT,CurrencyKey INT, SalesTerritoryKey INT, SalesOrderNumber VARCHAR(200), 
  SalesOrderLineNumber INT,RevisionNumber INT,OrderQuantity INT, UnitPrice DECIMAL(12,4), ExtendedAmount DECIMAL(12,4), UnitPriceDiscountPct DECIMAL(12,4), 
  DiscountAmount DECIMAL(12,4),ProductStandardCost DECIMAL(12,4),TotalProductCost DECIMAL(12,4),SalesAmount DECIMAL(12,4),TaxAmt DECIMAL(12,4), Freight DECIMAL(12,4),
  CarrierTrackingNumber VARCHAR(50), CustomerPONumber VARCHAR(50),OrderDate DATE,DueDate DATE, ShipDate DATE 
);


LOAD DATA LOCAL INFILE 'C:/Users/prave/OneDrive/SQL & Tableau Adventure/All Adventure Works Datasets in CSV/FactInternetSales.csv'
INTO TABLE FactinternetSales
FIELDS TERMINATED BY ','
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;

-- ------------------------------------------2ND FACT TABLE ------------------------------------------------------------------------------------------------------------------
-- Total rows 54771 

CREATE TABLE Fact_internet_Sales_New 
(ProductKey INT, OrderDateKey INT, DueDateKey INT, ShipDateKey INT, CustomerKey INT,PromotionKey INT,CurrencyKey INT, SalesTerritoryKey INT, SalesOrderNumber VARCHAR(200), 
  SalesOrderLineNumber INT,RevisionNumber INT,OrderQuantity INT, UnitPrice DECIMAL(12,4), ExtendedAmount DECIMAL(12,4), UnitPriceDiscountPct DECIMAL(12,4), 
  DiscountAmount DECIMAL(12,4),ProductStandardCost DECIMAL(12,4),TotalProductCost DECIMAL(12,4),SalesAmount DECIMAL(12,4),TaxAmt DECIMAL(12,4), Freight DECIMAL(12,4),
  CarrierTrackingNumber VARCHAR(50), CustomerPONumber VARCHAR(50),OrderDate DATE,DueDate DATE,ShipDate DATE
);

LOAD DATA LOCAL INFILE 'C:/Users/prave/OneDrive/SQL & Tableau Adventure/All Adventure Works Datasets in CSV/Fact_Internet_Sales_New.csv'
INTO TABLE Fact_internet_Sales_New
FIELDS TERMINATED BY ','
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;

-- ------------------------------------------UNION BOTH TABLE ------------------------------------------------------------------------------------------------------------------
-- Total rows after union 60398

CREATE TABLE Mainfact_Sales AS 
SELECT * FROM FactinternetSales
UNION ALL 
SELECT * FROM Fact_internet_Sales_New;


ALTER TABLE Mainfact_Sales
ADD CONSTRAINT  fk_productkey FOREIGN KEY (ProductKey) REFERENCES Dim_Products(Productkey),
ADD CONSTRAINT  fk_orderdatekey  FOREIGN KEY (OrderDateKey) REFERENCES Dim_Date(OrderDateKey),
ADD CONSTRAINT  fk_customerkey FOREIGN KEY (CustomerKey) REFERENCES Dim_customers(CustomerKey),
ADD CONSTRAINT  fk_SalesTerritory FOREIGN KEY (SalesTerritoryKey) REFERENCES Dim_Salesterritory(SalesTerritoryKey);

-- ======================================================================================================================================================================================================================================================================================================================
-- Data Validation 
SELECT *
FROM Mainfact_Sales; 

describe Mainfact_Sales;


-- ========================================================================================================================================================================================================================================================================================================================================

-- 1.Lookup the productname from the Product sheet to Sales sheet.

SELECT M.*, P.EnglishProductName As 'Product name'
FROM Mainfact_Sales AS M LEFT JOIN Dim_Products AS P ON M.ProductKey = P.ProductKey;

-- ========================================================================================================================================================================================================================================================================================================================================

-- 2.Lookup the Customerfullname from the Customer and Unit Price from Product sheet to Sales sheet.


SELECT M.*,CONCAT(C.FirstName," ",C.MiddleName," ",C.LastName) As FullName, P.`Unit price`
FROM  mainfact_sales AS M LEFT JOIN dim_customers AS C ON M.CustomerKey = C.CustomerKey 
LEFT JOIN dim_products as P ON M.Productkey = P.ProductKey;



-- ========================================================================================================================================================================================================================================================================================================================================

-- 3.calcuate the following fields from the Orderdatekey field ( First Create a Date Field from Orderdatekey)
--    A.Year
--    B.Monthno
--    C.Monthfullname
--    D.Quarter(Q1,Q2,Q3,Q4)
--    E. YearMonth ( YYYY-MMM)
--    F. Weekdayno
--    G.Weekdayname
--    H.FinancialMOnth
--    I. Financial Quarter

SELECT *
FROM mainfact_sales;

-- A. YEAR
SELECT YEAR(STR_TO_DATE(OrderDateKey, '%Y%m%d')) AS YEAR
FROM mainfact_sales;

-- B. Month
SELECT MONTH(STR_TO_DATE(OrderDateKey, '%Y%m%d')) AS Month_no
FROM mainfact_sales;

-- C. Full Month Name
SELECT MonthName(STR_TO_DATE(OrderDateKey, '%Y%m%d')) AS Month_Name
FROM mainfact_sales;

-- D. Quarters
SELECT QUARTER(STR_TO_DATE(OrderDateKey, '%Y%m%d')) AS Quarter_no 
FROM mainfact_sales;


-- E  Year Month
SELECT DATE_FORMAT(STR_TO_DATE(OrderDateKey, '%Y%m%d'), '%Y-%b') AS `Year-Month`
FROM mainfact_sales;

-- F Week Day No
SELECT dayofweek(STR_TO_DATE(OrderDateKey, '%Y%m%d')) AS Week_Day
FROM mainfact_sales;

-- G WeekDay Name
SELECT dayname(STR_TO_DATE(OrderDateKey, '%Y%m%d')) AS Week_Name
FROM mainfact_sales;


-- H. FinancialMonth

SELECT CASE WHEN MONTH(STR_TO_DATE(OrderDateKey, "%Y%m%d")) >=4 THEN 
MONTH(STR_TO_DATE(OrderDateKey, "%Y%m%d")) -3
ELSE MONTH(STR_TO_DATE(OrderDateKey,"%Y%m%d")) + 9
END AS `Financial Month`
FROM mainfact_sales;

--   I. Financial Quarter

SELECT CASE WHEN MONTH(STR_TO_DATE(OrderDateKey,"%Y%m%d")) BETWEEN 4 AND  6 THEN "Q1" 
 WHEN MONTH(STR_TO_DATE(OrderDateKey, "%Y%m%d")) BETWEEN 7 AND 9 THEN "Q2"
 WHEN MONTH(STR_TO_DATE(OrderDateKey, "%Y%m%d")) BETWEEN 10 AND 12 THEN "Q3"
 WHEN MONTH(STR_TO_DATE(OrderDateKey, "%Y%m%d")) BETWEEN 1 AND 3 THEN "Q4" END AS `Financial Quarter`
FROM mainfact_sales;

-- ========================================================================================================================================================================================================================================================================================================================================
 
-- 4.Calculate the Sales amount uning the columns(unit price,order quantity,unit discount)

SELECT (OrderQuantity * UnitPrice *(1- UnitPriceDiscountPct)) AS Sales_Amount, SalesAmount AS Aldy_Cal_sales_amt
FROM  mainfact_sales;

-- ========================================================================================================================================================================================================================================================================================================================================

-- 5.Calculate the Productioncost uning the columns(unit cost ,order quantity)

SELECT *,(OrderQuantity * ProductStandardCost) As `Production Cost`
FROM mainfact_sales;


-- ========================================================================================================================================================================================================================================================================================================================================

-- 6.Calculate the profit.

SELECT Round((SalesAmount - TotalProductCost),2) AS Profit
FROM mainfact_sales;
-- =========================================================================================================================

-- Q7 Pivot Table (Month vs Sales, Year as Filter)

SELECT YEAR(OrderDate) AS Year,MONTH(OrderDate) AS Month,SUM(SalesAmount) AS Total_Sales
FROM mainfact_sales
GROUP BY YEAR(OrderDate), MONTH(OrderDate)
ORDER BY Year, Month;

-- =====================================================================================================

-- 8.Create a Bar chart to show yearwise Sales


SELECT YEAR(OrderDate) AS Year, SUM(SalesAmount) AS Total_Sales
FROM mainfact_sales
GROUP BY YEAR(OrderDate)
ORDER BY Year;

-- =========================================================================================================================
-- Q9 Month-wise Sales

SELECT YEAR(OrderDate) AS Year,MONTH(OrderDate) AS Month,SUM(SalesAmount) AS Total_Sales
FROM mainfact_sales
GROUP BY YEAR(OrderDate), MONTH(OrderDate)
ORDER BY Year, Month;

-- ======================================================================================================================================

-- Q10 Quarter-wise Sales

SELECT YEAR(OrderDate) AS Year,DATEPART(QUARTER, OrderDate) AS Quarter,SUM(SalesAmount) AS Total_Sales
FROM mainfact_sales
GROUP BY YEAR(OrderDate), DATEPART(QUARTER, OrderDate)
ORDER BY Year, Quarter;

-- ========================================================================================================================================================================================================================================================================================================================================
-- 12.Build addtional KPI /Charts for Performance by Products, Customers, Region

-- Total Sales

SELECT ROUND(SUM(SalesAmount),2) AS `Total Sales`
FROM mainfact_sales;

-- Total Profit

SELECT ROUND(SUM(SalesAmount - ProductStandardCost),2)  AS Profit
FROM mainfact_sales;


-- Total Customers

SELECT count(CustomerKey) AS `Total Customers`
FROM dim_customers;

-- Total Orders

SELECT COUNT(OrderDateKey) AS `Total Orders`
FROM mainfact_sales;

-- Total Frights

SELECT SUM(Freight) AS `Total Freight charge`
FROM mainfact_sales;


-- Top 5 Products By Sales 

SELECT P.EnglishProductName AS `Product Name`, ROUND(SUM(M.SalesAmount),2) AS Sales
FROM mainfact_sales AS M LEFT JOIN dim_products AS P ON M.ProductKey = P.ProductKey
GROUP BY P.EnglishProductName
ORDER BY Sales DESC
LIMIT 5 ; 



-- ===============================================================================================================================================================================================


