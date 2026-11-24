/*
============================================================
Course: IT 143
Assignment: 5.2 - My Communities Analysis: Create Answers
Community: MyFC
Author: David Ebedot
Date: November 24, 2026
Description: SQL queries created to answer questions about
the MyFC community dataset.
============================================================
*/

/* ============================================================
   Question 1:
   Which team has the highest total monthly salary expenditure
   across all players?
   Original Author: Bosoll Simalambo

   Answer: The query calculates the total monthly salary for
   each team and sorts the results from highest to lowest.
   ============================================================ */

SELECT
    t.t_code AS Team,
    SUM(f.mtd_salary) AS Total_Monthly_Salary
FROM tblPlayerFact AS f
INNER JOIN tblPlayerDim AS p
    ON f.pl_id = p.pl_id
INNER JOIN tblTeamDim AS t
    ON p.t_id = t.t_id
GROUP BY
    t.t_code
ORDER BY
    Total_Monthly_Salary DESC;
GO

/* ============================================================
   Question 2:
   How many players are still active?
   Original Author: Elena Lucia Chua Valverde

   Answer: The dataset contains 350 players. However, the
   database does not have a column that directly identifies
   active or inactive player status.
   ============================================================ */

SELECT
    COUNT(*) AS Total_Players
FROM tblPlayerDim;
GO

/* ============================================================
   Question 3:
   How many players are on each team?
   Original Author: David Ebedot

   Answer: This query returns the player count for each of
   the 14 teams in the MyFC dataset.
   ============================================================ */

SELECT
    t.t_code AS Team,
    COUNT(p.pl_id) AS Player_Count
FROM tblPlayerDim AS p
INNER JOIN tblTeamDim AS t
    ON p.t_id = t.t_id
GROUP BY
    t.t_code
ORDER BY
    Player_Count DESC;
GO

/* ============================================================
   Question 4:
   Which team has the most players?
   Original Author: David Ebedot

   Answer: U14 has the most players, with 35 players.
   ============================================================ */

SELECT TOP 1
    t.t_code AS Team,
    COUNT(p.pl_id) AS Player_Count
FROM tblPlayerDim AS p
INNER JOIN tblTeamDim AS t
    ON p.t_id = t.t_id
GROUP BY
    t.t_code
ORDER BY
    Player_Count DESC;
GO