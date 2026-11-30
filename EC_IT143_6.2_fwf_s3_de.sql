/*
    Assignment: 6.2 - User Defined Functions and Triggers
    Section: Fun with Functions
    Script: S3 - Ad Hoc SQL Query
    Author: David Ebedot

    Question:
    How can we extract the first name from the ContactName column?

    Purpose:
    Test an ad hoc SQL query that extracts the first name from each
    contact name using LEFT, CHARINDEX, and CASE.
*/

USE EC_IT143_DA;
GO

SELECT
    ContactName,
    CASE
        WHEN CHARINDEX(' ', ContactName) > 0
        THEN LEFT(ContactName, CHARINDEX(' ', ContactName) - 1)
        ELSE ContactName
    END AS FirstName
FROM dbo.t_w3_schools_customers;