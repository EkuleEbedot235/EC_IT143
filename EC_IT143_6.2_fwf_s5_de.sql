/*
    Assignment: 6.2 - User Defined Functions and Triggers
    Section: Fun with Functions
    Script: S5 - Create User-Defined Function
    Author: David Ebedot

    Question:
    How can we extract the first name from the ContactName column?

    Answer:
    This scalar function accepts a contact name and returns the first name.
    It uses LEFT and CHARINDEX to locate the first space.

    Function:
    dbo.ufn_FirstName
*/

USE EC_IT143_DA;
GO

CREATE OR ALTER FUNCTION dbo.ufn_FirstName
(
    @ContactName VARCHAR(100)
)
RETURNS VARCHAR(100)
AS
BEGIN
    DECLARE @CleanName VARCHAR(100);

    SET @CleanName = LTRIM(RTRIM(@ContactName));

    RETURN LEFT(
        @CleanName,
        CHARINDEX(' ', @CleanName + ' ') - 1
    );
END;
GO