/*
    Assignment: 6.2 - User Defined Functions and Triggers
    Section: Fun with Functions
    Script: S4 - Research and Test the Solution
    Author: David Ebedot

    Question:
    How can we extract the first name from the ContactName column?

    Research:
    CHARINDEX searches for a specified character within a string
    and returns its position.

    LEFT returns characters from the beginning of a string.

    These functions can be combined to extract the first name
    before the first space in ContactName.

    Reference URLs:
    https://learn.microsoft.com/en-us/sql/t-sql/functions/charindex-transact-sql

    https://learn.microsoft.com/sql/t-sql/functions/left-transact-sql
*/

USE EC_IT143_DA;
GO

-- Test the researched solution.

SELECT
    ContactName,
    CASE
        WHEN CHARINDEX(' ', ContactName) > 0
        THEN LEFT(ContactName, CHARINDEX(' ', ContactName) - 1)
        ELSE ContactName
    END AS FirstName
FROM dbo.t_w3_schools_customers;