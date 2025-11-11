-- ============================================
-- Project: Crop Recommendation Database
-- Purpose: Demonstrate basic SQL skills (CREATE, INSERT, SELECT, UPDATE, DELETE, JOIN)
-- ============================================

-- Step 1: Create Database
CREATE DATABASE CropRecommendation;

-- Step 2: Use the Database
USE CropRecommendation;

-- Step 3: Create Tables
CREATE TABLE CropInfo (
    CropID INT PRIMARY KEY,
    CropName VARCHAR(50),
    SoilType VARCHAR(20),
    RecommendedSeason VARCHAR(20)
);

CREATE TABLE FarmerInfo (
    FarmerID INT PRIMARY KEY,
    FarmerName VARCHAR(50),
    State VARCHAR(50)
);

CREATE TABLE CropSales (
    SaleID INT PRIMARY KEY,
    CropID INT,
    FarmerID INT,
    Quantity INT,
    SaleDate DATE,
    FOREIGN KEY (CropID) REFERENCES CropInfo(CropID),
    FOREIGN KEY (FarmerID) REFERENCES FarmerInfo(FarmerID)
);

-- Step 4: Insert Sample Data
INSERT INTO CropInfo VALUES
(1, 'Wheat', 'Loamy', 'Winter'),
(2, 'Rice', 'Clay', 'Monsoon'),
(3, 'Maize', 'Sandy', 'Summer');

INSERT INTO FarmerInfo VALUES
(101, 'Ramesh', 'Andhra Pradesh'),
(102, 'Sita', 'Karnataka'),
(103, 'Rahul', 'Maharashtra');

INSERT INTO CropSales VALUES
(1001, 1, 101, 50, '2025-03-15'),
(1002, 2, 102, 100, '2025-06-20'),
(1003, 3, 103, 75, '2025-08-10');

-- Step 5: Sample Queries
-- Query 1: List all crops suitable for Loamy soil
SELECT * FROM CropInfo WHERE SoilType='Loamy';

-- Query 2: List all farmers from Karnataka
SELECT * FROM FarmerInfo WHERE State='Karnataka';

-- Query 3: Total quantity sold of each crop
SELECT c.CropName, SUM(s.Quantity) AS TotalQuantity
FROM CropInfo c
JOIN CropSales s ON c.CropID = s.CropID
GROUP BY c.CropName;

-- Query 4: Insert a new sale
INSERT INTO CropSales VALUES (1004, 1, 102, 30, '2025-09-01');

-- Query 5: Update recommended season of a crop
UPDATE CropInfo SET RecommendedSeason='Rabi' WHERE CropName='Wheat';

-- Query 6: Delete a crop sale record
DELETE FROM CropSales WHERE SaleID=1003;
