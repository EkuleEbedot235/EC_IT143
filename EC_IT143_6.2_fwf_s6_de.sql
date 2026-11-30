/*
    Assignment: 6.2 - User Defined Functions and Triggers
    Section: Fun with Functions
    Script: S6 - Compare UDF with Ad Hoc Query
    Author: David Ebedot

    Purpose:
    Compare the first names returned by the scalar function
    with those returned by the original ad hoc SQL query.
*/

USE EC_IT143_DA;
GO

SELECT
    ContactName,

    -- Ad hoc method
    CASE
        WHEN CHARINDEX(' ', ContactName) > 0
        THEN LEFT(ContactName, CHARINDEX(' ', ContactName) - 1)
        ELSE ContactName
    END AS AdHocFirstName,

    -- User-defined function method
    dbo.ufn_FirstName(ContactName) AS UDF_FirstName

FROM dbo.t_w3_schools_customers;