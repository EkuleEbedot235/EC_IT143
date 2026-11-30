/*
    Assignment: 6.2 - User Defined Functions and Triggers
    Section: Fun with Functions
    Script: S7 - Zero Results Test Using CTE
    Author: David Ebedot

    Purpose:
    Test the FirstName function using a Common Table Expression (CTE).
    The CTE is intentionally filtered to return zero customer records.
    Therefore, the final query is expected to return zero rows.
*/

USE EC_IT143_DA;
GO

WITH CustomerTest AS
(
    SELECT
        CustomerID,
        ContactName
    FROM dbo.t_w3_schools_customers
    WHERE CustomerID = -1
)
SELECT
    CustomerID,
    ContactName,
    dbo.ufn_FirstName(ContactName) AS FirstName
FROM CustomerTest;