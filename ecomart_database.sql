-- =====================================================
-- EcoMart Relational Database Design (PostgreSQL)
-- Author: Cole Bennington
-- Description:
-- Normalized retail sales database with indexing and
-- performance benchmarking queries.
-- =====================================================

-- =====================
-- TABLE CREATION
-- =====================

-- Countries Table
CREATE TABLE Countries (
    CountryID SERIAL PRIMARY KEY,
    Region VARCHAR(100) NOT NULL,
    CountryName VARCHAR(100) NOT NULL
);

-- Item Types Table
CREATE TABLE ItemTypes (
    ItemTypeID SERIAL PRIMARY KEY,
    ItemTypeName VARCHAR(100) NOT NULL
);

-- Orders Table
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CountryID INT REFERENCES Countries(CountryID),
    ItemTypeID INT REFERENCES ItemTypes(ItemTypeID),
    SalesChannel VARCHAR(50),
    OrderPriority VARCHAR(10),
    OrderDate DATE,
    ShipDate DATE,
    UnitsSold INT,
    UnitPrice NUMERIC(10,2),
    UnitCost NUMERIC(10,2),
    TotalRevenue NUMERIC(15,2),
    TotalCost NUMERIC(15,2),
    TotalProfit NUMERIC(15,2)
);

-- =====================
-- DATA IMPORT / STAGING
-- =====================

-- Raw data was imported into a staging table (sales_data)
-- using PostgreSQL COPY command from CSV.
-- 100,000 records were loaded prior to transformation.

INSERT INTO Countries (Region, CountryName)
SELECT DISTINCT Region, Country
FROM sales_data;

INSERT INTO ItemTypes (ItemTypeName)
SELECT DISTINCT "Item Type"
FROM sales_data;

INSERT INTO Orders (
    OrderID, CountryID, ItemTypeID, SalesChannel, OrderPriority,
    OrderDate, ShipDate, UnitsSold, UnitPrice, UnitCost,
    TotalRevenue, TotalCost, TotalProfit
)

-- =====================
-- DATA TRANSFORMATION
-- =====================

SELECT
    sd."Order ID",
    c.CountryID,
    it.ItemTypeID,
    sd."Sales Channel",
    sd."Order Priority",
    TO_DATE(sd."Order Date", 'MM/DD/YYYY'),
    TO_DATE(sd."Ship Date", 'MM/DD/YYYY'),
    sd."Units Sold",
    sd."Unit Price",
    sd."Unit Cost",
    sd."Total Revenue",
    sd."Total Cost",
    sd."Total Profit"
FROM sales_data sd
JOIN Countries c ON sd.Country = c.CountryName
JOIN ItemTypes it ON sd."Item Type" = it.ItemTypeName;

-- =====================
-- BUSINESS ANALYSIS QUERIES
-- =====================

SELECT OrderID, TotalProfit
FROM Orders
ORDER BY TotalProfit DESC
LIMIT 5;

SELECT c.RegionName, SUM(o.TotalRevenue) AS TotalRevenue
FROM Orders o
JOIN Countries c ON o.CountryID = c.CountryID
GROUP BY c.RegionName
ORDER BY TotalRevenue DESC;

SELECT i.ItemTypeName, SUM(o.UnitsSold) AS TotalUnitsSold
FROM Orders o
JOIN ItemTypes i ON o.ItemTypeID = i.ItemTypeID
GROUP BY i.ItemTypeName
ORDER BY TotalUnitsSold DESC;

-- =====================
-- INDEX CREATION
-- =====================

CREATE INDEX idx_countryid ON Orders(CountryID);
CREATE INDEX idx_itemtypeid ON Orders(ItemTypeID);
CREATE INDEX idx_orderdate ON Orders(OrderDate);
CREATE INDEX idx_totalprofit ON Orders(TotalProfit);
