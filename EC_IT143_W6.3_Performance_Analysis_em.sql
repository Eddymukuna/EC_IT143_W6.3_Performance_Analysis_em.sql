/*
*****************************************************************************************************************
NAME:    EC_IT143_W6.3_Performance_Analysis_em.sql
PURPOSE: Demonstrate execution plans, missing index recommendations, and index creation in AdventureWorks.
AUTHOR:  Eddy Mukuna
DATE:    December 5, 2026
*****************************************************************************************************************
*/

USE AdventureWorks2022; -- Change to AdventureWorks2019 if that is your version
GO

-- ==============================================================================================================
-- QUERY 1: Sales.SalesOrderHeader (Filtering on unindexed character column: PurchaseOrderNumber)
-- ==============================================================================================================

-- Step 1: Run query with Actual Execution Plan enabled (Ctrl + M) to view Subtree Cost & Missing Index warning
SELECT 
    SalesOrderID,
    OrderDate,
    PurchaseOrderNumber,
    TotalDue
FROM Sales.SalesOrderHeader
WHERE PurchaseOrderNumber = 'PO522145787';
GO

-- Step 2: Create the recommended Nonclustered Index (Generated from Missing Index Details)
CREATE NONCLUSTERED INDEX IX_SalesOrderHeader_PurchaseOrderNumber
ON [Sales].[SalesOrderHeader] ([PurchaseOrderNumber])
INCLUDE ([OrderDate], [TotalDue]);
GO

-- Step 3: Re-run Query 1 to verify improved performance (lower Estimated Subtree Cost & Index Seek)
SELECT 
    SalesOrderID,
    OrderDate,
    PurchaseOrderNumber,
    TotalDue
FROM Sales.SalesOrderHeader
WHERE PurchaseOrderNumber = 'PO522145787';
GO


-- ==============================================================================================================
-- QUERY 2: Person.Person (Filtering on unindexed character column: FirstName)
-- ==============================================================================================================

-- Step 1: Run query with Actual Execution Plan enabled (Ctrl + M)
SELECT 
    BusinessEntityID,
    FirstName,
    MiddleName,
    LastName
FROM Person.Person
WHERE FirstName = 'Ken';
GO

-- Step 2: Create the recommended Nonclustered Index (Generated from Missing Index Details)
CREATE NONCLUSTERED INDEX IX_Person_FirstName
ON [Person].[Person] ([FirstName])
INCLUDE ([MiddleName], [LastName]);
GO

-- Step 3: Re-run Query 2 to verify improved performance (lower Estimated Subtree Cost & Index Seek)
SELECT 
    BusinessEntityID,
    FirstName,
    MiddleName,
    LastName
FROM Person.Person
WHERE FirstName = 'Ken';
GO