/*
    Assignment: 6.2 - User Defined Functions and Triggers
    Section: Fun with Functions
    Script: S2 - Begin Creating Answer
    Author: David Ebedot

    Question:
    How can we extract the first name from the ContactName column?

    Answer:
    We can use SQL Server string functions such as LEFT and CHARINDEX
    to locate the first space in a contact name and return the text
    before that space. The CASE statement handles names without spaces.
*/

USE EC_IT143_DA;
GO