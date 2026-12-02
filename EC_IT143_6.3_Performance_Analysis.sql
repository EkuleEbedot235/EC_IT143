/*
    Assignment: IT143 Week 6.3 - Performance Analysis
    Database: AdventureWorks2022

    Includes two queries, recommended index creation statements,
    and repeat queries for reviewing the actual execution plans.
    In SSMS, press Ctrl+M to include the Actual Execution Plan.
*/

USE AdventureWorks2022;
GO

/* EXERCISE 1: Person.Address - search by City */

/* Run before creating the index and review the execution plan. */
SELECT
    AddressID,
    City,
    PostalCode
FROM Person.Address
WHERE City = 'Bothell';
GO

/* Create the recommended index if it does not already exist. */
IF NOT EXISTS
(
    SELECT 1
    FROM sys.indexes
    WHERE name = N'IX_Address_City'
      AND object_id = OBJECT_ID(N'Person.Address')
)
BEGIN
    CREATE NONCLUSTERED INDEX IX_Address_City
    ON Person.Address (City);
END;
GO

/* Run again and review the execution plan after indexing. */
SELECT
    AddressID,
    City,
    PostalCode
FROM Person.Address
WHERE City = 'Bothell';
GO


/* EXERCISE 2: Sales.SalesOrderHeader - search by TerritoryID */

/* Run before creating the index and review the execution plan. */
SELECT
    SalesOrderID,
    OrderDate,
    CustomerID,
    TerritoryID,
    TotalDue
FROM Sales.SalesOrderHeader
WHERE TerritoryID = 1;
GO

/* Create the recommended index if it does not already exist. */
IF NOT EXISTS
(
    SELECT 1
    FROM sys.indexes
    WHERE name = N'IX_SalesOrderHeader_TerritoryID'
      AND object_id = OBJECT_ID(N'Sales.SalesOrderHeader')
)
BEGIN
    CREATE NONCLUSTERED INDEX IX_SalesOrderHeader_TerritoryID
    ON Sales.SalesOrderHeader (TerritoryID)
    INCLUDE (OrderDate, CustomerID, TotalDue);
END;
GO

/* Run again and review the execution plan after indexing. */
SELECT
    SalesOrderID,
    OrderDate,
    CustomerID,
    TerritoryID,
    TotalDue
FROM Sales.SalesOrderHeader
WHERE TerritoryID = 1;
GO

/*
    Notes from the observed execution plans:
    - Person.Address initially showed an Index Scan and a missing-index
      recommendation with impact 97.9636%. After indexing, the plan used
      IX_Address_City with an Index Seek and a Key Lookup.
    - Sales.SalesOrderHeader initially showed a Clustered Index Scan and
      a missing-index recommendation with impact 97.2119%. After indexing,
      the plan used IX_SalesOrderHeader_TerritoryID with an Index Seek.
    - Record estimated subtree costs from the execution plans in SSMS.
      Do not treat estimated cost as the same thing as elapsed time.
*/
