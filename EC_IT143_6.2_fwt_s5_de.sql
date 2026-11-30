/*
    Assignment: 6.2 - User Defined Functions and Triggers
    Section: Fun with Triggers
    Script: S5 - Test the Trigger
    Author: David Ebedot

    Purpose:
    Test whether the trigger automatically records the
    modification date and SQL Server user.
*/

USE EC_IT143_DA;
GO

-- Fire the trigger without changing the customer's City.
UPDATE dbo.t_w3_schools_customers
SET City = City
WHERE CustomerID = 1;
GO

-- Verify the tracking information.
SELECT
    CustomerID,
    CustomerName,
    City,
    LastModifiedDate,
    LastModifiedBy
FROM dbo.t_w3_schools_customers
WHERE CustomerID = 1;
GO