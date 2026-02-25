-- FirstName, LastName, Title, Age, Salary
-- 1.
SELECT * FROM Employee;
-- 2.
SELECT FirstName, Age, Salary 
From Employee;
-- 3.
SELECT FirstName AS Name 
FROM Employee; 
-- 4.
SELECT FirstName+' '+LastName AS Name 
FROM Employee;
-- 5.
SELECT *
FROM Employee
WHERE Salary > 38000;
-- 6.
SELECT FirstName, LastName
FROM Employee
WHERE Age < 24;
-- 7.
SELECT FirstName, LastName, Salary
FROM Employee
WHERE Title LIKE '%Programmer%';
-- 8.
SELECT *
FROM Employee
WHERE LastName LIKE '%O%';
-- 9.
SELECT LastName
FROM Employee
WHERE FirstName = 'Kelly';
-- 10.
SELECT *
FROM Employee
WHERE LastName LIKE '%Moore';
-- 11.
SELECT *
FROM Employee
WHERE Age >= 35;
-- 12.
SELECT FirstName, LastName, Age, Salary
FROM Employee
WHERE Age > 24 AND Age < 43;
-- 13.
SELECT FirstName, Title, LastName
FROM Employee
WHERE Age BETWEEN 28 AND 62
AND Salary > 31250;
-- 14.
SELECT *
FROM dbo.Employee
WHERE Age <= 48
AND Salary >= 21520;
-- 15.
SELECT FirstName, Age
FROM Employee
WHERE FirstName LIKE 'John%'
AND Salary BETWEEN 25000 AND 35000;
-- 16.
SELECT *
FROM Employee
ORDER BY Age DESC;
-- 17.
SELECT *
FROM Employee
ORDER BY Age ASC;
-- 18.
SELECT *
FROM Employee
ORDER BY Salary DESC;
-- 19.
SELECT *
FROM Employee
ORDER BY Salary ASC;
-- 20.
SELECT *
FROM Employee
WHERE Age >= 17
ORDER BY Salary ASC;
-- 21.
SELECT *
FROM Employee
WHERE Age <= 34
ORDER BY Salary DESC;
-- 22.
SELECT *
FROM Employee
ORDER BY LEN(FirstName) ASC;
-- 23.
SELECT COUNT(*) AS TotalEmployees
FROM Employee
WHERE Age > 45;
-- 24.
SELECT FirstName, Age + 5 AS NewAge, Salary - 250 AS NewSalary
FROM Employee;
-- 25.
SELECT COUNT(*) AS TotalEmployees
FROM Employee
WHERE LastName LIKE '%re'OR LastName LIKE '%ri' OR LastName LIKE '%ks';
-- 26.
SELECT AVG(Salary) AS AvgSalary
FROM Employee;
-- 27.
SELECT AVG(Salary) AS AvgSalary
FROM Employee
WHERE Title = 'Fresher';
-- 28.
SELECT AVG(Age) AS AvgAge
FROM Employee
WHERE Title = 'Programmer';
-- 29.
SELECT AVG(Salary) AS AvgSalary
FROM Employee
WHERE Age BETWEEN 35 AND 50;
-- 30.
SELECT COUNT(*) AS TotalFreshers
FROM Employee
WHERE Title = 'Fresher';
-- 31.
-- SELECT 
--     (COUNT(CASE WHEN Title = 'Programmer' THEN 1 END) * 100.0) 
--     / COUNT(*) AS ProgrammerPercentagef
-- FROM Employee;
-- 32.
SELECT SUM(Salary) AS TotalSalary
FROM Employee
WHERE Age >= 40;
-- 33.
SELECT SUM(Salary) AS TotalMonthlySalary
FROM Employee
WHERE Title IN ('Fresher', 'Programmer');
-- 34.
SELECT SUM(Salary) * 36 AS TotalSalaryFor3Years
FROM Employee
WHERE Title = 'Fresher'
AND Age > 27;
-- 35.
SELECT FirstName, LastName, Age
FROM Employee
WHERE Age = (
    SELECT MAX(Age)
    FROM Employee
    WHERE Salary < 35000
);
-- 36.
SELECT FirstName, LastName, Age
FROM Employee
WHERE Title = 'General Manager'
AND Age = (
    SELECT MIN(Age)
    FROM Employee
    WHERE Title = 'General Manager'
);
-- 37.
SELECT FirstName, LastName, Age
FROM Employee
WHERE Title = 'Fresher'
AND Salary < 35000
AND Age = (
    SELECT MAX(Age)
    FROM Employee
    WHERE Title = 'Fresher'
    AND Salary < 35000
);
-- 38.
SELECT FirstName, Age
FROM Employee
WHERE (FirstName LIKE 'John%' 
       OR FirstName LIKE 'Michael%')
AND Salary BETWEEN 17000 AND 26000;
-- 39.
SELECT Title, COUNT(*) AS TotalEmployees
FROM Employee
GROUP BY Title
ORDER BY TotalEmployees ASC;
-- 40.
SELECT Title, AVG(Salary) AS AvgSalary
FROM Employee
GROUP BY Title;
-- 41.
SELECT AVG(Salary) AS AvgSalary
FROM Employee
WHERE Title <> 'Fresher';
-- 42.
SELECT Title, AVG(Age) AS AvgAge
FROM Employee
GROUP BY Title;
-- 43.
SELECT Title, COUNT(*) AS TotalEmployees
FROM Employee
WHERE Age BETWEEN 25 AND 40
GROUP BY Title;
-- 44.
SELECT Title, AVG(Salary) AS AvgSalary
FROM Employee
GROUP BY Title
HAVING AVG(Salary) >= 25000;
-- 45.
SELECT Title, SUM(Age) AS TotalAge FROM Employee
GROUP BY Title
HAVING SUM(Age) > 30;
-- UPDATE COMMANDS 
-- 1.
UPDATE Employee SET LastName = 'Moore' WHERE FirstName = 'Lisa'
AND LastName = 'Ray';
-- 2.
UPDATE Employee SET Age = Age + 1, Salary = Salary + 5000 WHERE FirstName = 'Ginger'
AND LastName = 'Finger';
-- 3.
UPDATE Employee SET Title = 'Engineer'
WHERE Title = 'Programmer';
-- 4.
UPDATE Employee SET Salary = Salary + 3500
WHERE Salary < 30000;
-- 5.
UPDATE Employee SET Salary = Salary - (Salary * 0.15)
WHERE Salary > 35500;











