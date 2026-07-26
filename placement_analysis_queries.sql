
SELECT COUNT(*) AS Total_Students
FROM students;

SELECT COUNT(*) AS Placed_Students
FROM students
WHERE Placement_Status = 'Placed';

SELECT COUNT(*) AS Not_Placed
FROM students
WHERE Placement_Status = 'Not Placed';

SELECT
ROUND(
COUNT(CASE WHEN Placement_Status='Placed' THEN 1 END)
*100.0/COUNT(*),2)
AS Placement_Percentage
FROM students;

SELECT ROUND(AVG(CGPA),2) AS Average_CGPA
FROM students;

SELECT MAX(CGPA) AS Highest_CGPA
FROM students;

SELECT MIN(CGPA) AS Lowest_CGPA
FROM students;

SELECT ROUND(AVG(CGPA),2) AS Avg_CGPA_Placed
FROM students
WHERE Placement_Status='Placed';

SELECT Branch,
       COUNT(*) AS Total_Students
FROM students
GROUP BY Branch;

SELECT Branch,
       COUNT(*) AS Placed_Students
FROM students
WHERE Placement_Status = 'Placed'
GROUP BY Branch;

SELECT Gender,
       COUNT(*) AS Total_Students
FROM students
GROUP BY Gender;

SELECT Gender,
       COUNT(*) AS Placed_Students
FROM students
WHERE Placement_Status = 'Placed'
GROUP BY Gender;

SELECT Branch,
       COUNT(*) AS Placed_Students
FROM students
WHERE Placement_Status = 'Placed'
GROUP BY Branch
ORDER BY Placed_Students DESC;

SELECT Branch,
       ROUND(AVG(CGPA),2) AS Average_CGPA
FROM students
GROUP BY Branch
ORDER BY Average_CGPA DESC;

SELECT Branch,
       ROUND(AVG(Coding_Skills),2) AS Avg_Coding
FROM students
GROUP BY Branch
ORDER BY Avg_Coding DESC;

SELECT Branch,
       ROUND(AVG(Communication_Skills),2) AS Avg_Communication
FROM students
GROUP BY Branch
ORDER BY Avg_Communication DESC;

SELECT
    Branch,
    COUNT(*) AS Total_Students,
    SUM(CASE WHEN Placement_Status = 'Placed' THEN 1 ELSE 0 END) AS Placed_Students,
    ROUND(
        SUM(CASE WHEN Placement_Status = 'Placed' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS Placement_Rate
FROM students
GROUP BY Branch
ORDER BY Placement_Rate DESC;

SELECT
    Gender,
    COUNT(*) AS Total_Students,
    SUM(CASE WHEN Placement_Status='Placed' THEN 1 ELSE 0 END) AS Placed,
    ROUND(
        SUM(CASE WHEN Placement_Status='Placed' THEN 1 ELSE 0 END)*100.0/COUNT(*),
        2
    ) AS Placement_Rate
FROM students
GROUP BY Gender;

SELECT
    Internships,
    COUNT(*) AS Students,
    ROUND(AVG(CGPA),2) AS Avg_CGPA,
    ROUND(
        SUM(CASE WHEN Placement_Status='Placed' THEN 1 ELSE 0 END)*100.0/COUNT(*),
        2
    ) AS Placement_Rate
FROM students
GROUP BY Internships
ORDER BY Internships;

SELECT
    Projects,
    COUNT(*) AS Students,
    ROUND(
        SUM(CASE WHEN Placement_Status='Placed' THEN 1 ELSE 0 END)*100.0/COUNT(*),
        2
    ) AS Placement_Rate
FROM students
GROUP BY Projects
ORDER BY Projects;

SELECT
    Certifications,
    COUNT(*) AS Students,
    ROUND(
        SUM(CASE WHEN Placement_Status='Placed' THEN 1 ELSE 0 END)*100.0/COUNT(*),
        2
    ) AS Placement_Rate
FROM students
GROUP BY Certifications
ORDER BY Certifications;

SELECT
    Backlogs,
    COUNT(*) AS Students,
    ROUND(
        SUM(CASE WHEN Placement_Status='Placed' THEN 1 ELSE 0 END)*100.0/COUNT(*),
        2
    ) AS Placement_Rate
FROM students
GROUP BY Backlogs
ORDER BY Backlogs;

SELECT
    Student_ID,
    Branch,
    CGPA,
    Placement_Status
FROM students
ORDER BY CGPA DESC
LIMIT 10;

SELECT
    Placement_Status,
    ROUND(AVG(CGPA),2) AS Avg_CGPA,
    ROUND(AVG(Coding_Skills),2) AS Avg_Coding,
    ROUND(AVG(Communication_Skills),2) AS Avg_Communication,
    ROUND(AVG(Aptitude_Test_Score),2) AS Avg_Aptitude
FROM students
GROUP BY Placement_Status;

SELECT
    Branch,
    COUNT(*) AS Total_Students
FROM students
GROUP BY Branch
HAVING COUNT(*) > 2000;

SELECT
    Branch,
    ROUND(
        SUM(CASE WHEN Placement_Status='Placed' THEN 1 ELSE 0 END)*100.0/COUNT(*),
        2
    ) AS Placement_Rate
FROM students
GROUP BY Branch
ORDER BY Placement_Rate DESC
LIMIT 1;
