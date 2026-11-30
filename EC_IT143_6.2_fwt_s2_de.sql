/*
    Assignment: 6.2 - User Defined Functions and Triggers
    Section: Fun with Triggers
    Script: S3 - Research and Test the Solution
    Author: David Ebedot

    Question:
    How can we automatically track the date and time a customer
    record is updated?

    Research:
    SQL Server DML triggers are special procedures that automatically
    execute when data modification events occur.

    An AFTER UPDATE trigger executes after a successful UPDATE
    statement on the specified table.

    This trigger can be used to update tracking information such as
    LastModifiedDate and LastModifiedBy.

    Reference:
    https://learn.microsoft.com/en-us/sql/t-sql/statements/
    create-trigger-transact-sql

    https://learn.microsoft.com/en-sg/sql/relational-databases/
    triggers/dml-triggers
*/