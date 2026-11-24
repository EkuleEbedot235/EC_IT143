/*
============================================================
Course: IT 143
Assignment: 5.2 - My Communities Analysis: Create Answers
Community: Simpsons
Author: David Ebedot
Date: November 24, 2026
Description: SQL queries created to answer questions about
the Simpsons community dataset.
============================================================
*/

/* ============================================================
   Question 1:
   How many transactions are recorded in each category?
   Original Author: David Ebedot

   Answer: This query counts the transactions in each category
   and sorts them from the highest count to the lowest.
   ============================================================ */

SELECT
    Category,
    COUNT(*) AS Transaction_Count
FROM Planet_Express
GROUP BY Category
ORDER BY Transaction_Count DESC;
GO

/* ============================================================
   Question 2:
   Which category has the highest total spending?
   Original Author: David Ebedot

   Answer: The query calculates the total amount spent in each
   category and sorts the categories from highest to lowest.
   ============================================================ */

SELECT
    Category,
    SUM(Amount) AS Total_Spending
FROM Planet_Express
GROUP BY Category
ORDER BY Total_Spending DESC;
GO

/* ============================================================
   Question 3:
   How much total debit and credit is recorded for each member?
   Original Author: David Ebedot

   Answer: The query calculates the total debit and credit for
   each member from the FBS_Viza_Costmo transaction table.
   ============================================================ */

SELECT
    Member_Name,
    SUM(COALESCE(Debit, 0)) AS Total_Debit,
    SUM(COALESCE(Credit, 0)) AS Total_Credit
FROM FBS_Viza_Costmo
GROUP BY Member_Name
ORDER BY Member_Name;
GO

/* ============================================================
   Question 4:
   How can we join Family_Data with the transaction table to
   analyze family members' employment information and
   financial transactions?
   Original Author: Faith Nnadi

   Answer: The query joins Family_Data with FBS_Viza_Costmo
   to show each family member's job title, employment status,
   department, total debit, and total credit.
   ============================================================ */

SELECT
    d.Name AS Member_Name,
    d.Job_Title,
    d.Status,
    d.Department_Code,
    SUM(COALESCE(f.Debit, 0)) AS Total_Debit,
    SUM(COALESCE(f.Credit, 0)) AS Total_Credit
FROM Family_Data AS d
LEFT JOIN FBS_Viza_Costmo AS f
    ON d.Name = f.Member_Name
GROUP BY
    d.Name,
    d.Job_Title,
    d.Status,
    d.Department_Code
ORDER BY
    d.Name;
GO