/*
    Assignment: 6.2 - User Defined Functions and Triggers
    Section: Fun with Triggers
    Script: S4 - Create AFTER UPDATE Trigger
    Author: David Ebedot

    Purpose:
    Track when a customer record is modified and who modified it.
*/

USE EC_IT143_DA;
GO

-- Add tracking columns if they do not already exist.
IF COL_LENGTH('dbo.t_w3_schools_customers', 'LastModifiedDate') IS NULL
BEGIN
    ALTER TABLE dbo.t_w3_schools_customers
    ADD LastModifiedDate DATETIME NULL;
END;
GO

IF COL_LENGTH('dbo.t_w3_schools_customers', 'LastModifiedBy') IS NULL
BEGIN
    ALTER TABLE dbo.t_w3_schools_customers
    ADD LastModifiedBy VARCHAR(128) NULL;
END;
GO

-- Create the AFTER UPDATE trigger.
CREATE OR ALTER TRIGGER dbo.trg_Customers_LastModified
ON dbo.t_w3_schools_customers
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    -- Prevent the trigger from repeatedly calling itself.
    IF TRIGGER_NESTLEVEL() > 1
        RETURN;

    UPDATE C
    SET
        LastModifiedDate = GETDATE(),
        LastModifiedBy = SUSER_NAME()
    FROM dbo.t_w3_schools_customers AS C
    INNER JOIN inserted AS I
        ON C.CustomerID = I.CustomerID;
END;
GO