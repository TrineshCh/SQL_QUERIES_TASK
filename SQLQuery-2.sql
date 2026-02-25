-- Employees
-- OrderDetails
-- Orders
-- Products
-- Shippers
-- Suppliers

-- 1
SELECT DISTINCT e.FirstName, e.LastName
FROM Employees e
JOIN Orders o ON e.EmployeeID = o.EmployeeID
WHERE o.OrderDate BETWEEN '1996-08-15' AND '1997-08-15';

-- 2
SELECT DISTINCT EmployeeID
FROM Orders
WHERE OrderDate < '1996-10-16';

-- 3
SELECT SUM(od.Quantity) AS TotalProducts
FROM Orders o
JOIN OrderDetails od ON o.OrderID = od.OrderID
WHERE o.OrderDate BETWEEN '1997-01-13' AND '1997-04-16';

-- 4
SELECT SUM(od.Quantity) AS TotalQuantity
FROM Employees e
JOIN Orders o ON e.EmployeeID = o.EmployeeID
JOIN OrderDetails od ON o.OrderID = od.OrderID
WHERE e.FirstName='Anne' AND e.LastName='Dodsworth'
AND o.OrderDate BETWEEN '1997-01-13' AND '1997-04-16';

-- 5
SELECT COUNT(*) AS TotalOrders
FROM Employees e
JOIN Orders o ON e.EmployeeID=o.EmployeeID
WHERE e.FirstName='Robert' AND e.LastName='King';

-- 6
SELECT SUM(od.Quantity) AS TotalProducts
FROM Employees e
JOIN Orders o ON e.EmployeeID=o.EmployeeID
JOIN OrderDetails od ON o.OrderID=od.OrderID
WHERE e.FirstName='Robert' AND e.LastName='King'
AND o.OrderDate BETWEEN '1996-08-15' AND '1997-08-15';

-- 7
SELECT DISTINCT
e.EmployeeID,
CONCAT(e.FirstName,' ',e.LastName) AS FullName,
e.HomePhone
FROM Employees e
JOIN Orders o ON e.EmployeeID=o.EmployeeID
WHERE o.OrderDate BETWEEN '1997-01-13' AND '1997-04-16';

-- 8
SELECT p.ProductID, p.ProductName, COUNT(*) AS OrderCount
FROM OrderDetails od
JOIN Products p ON od.ProductID=p.ProductID
GROUP BY p.ProductID, p.ProductName
ORDER BY OrderCount DESC
LIMIT 1;

-- 9
SELECT p.ProductID, p.ProductName, SUM(od.Quantity) AS TotalShipped
FROM Products p
LEFT JOIN OrderDetails od ON p.ProductID=od.ProductID
GROUP BY p.ProductID, p.ProductName
ORDER BY TotalShipped ASC
LIMIT 5;

-- 10
SELECT SUM(od.UnitPrice*od.Quantity*(1-od.Discount)) AS TotalAmount
FROM Employees e
JOIN Orders o ON e.EmployeeID=o.EmployeeID
JOIN OrderDetails od ON o.OrderID=od.OrderID
WHERE e.FirstName='Laura' AND e.LastName='Callahan'
AND o.OrderDate='1997-01-13';

-- 11
SELECT COUNT(DISTINCT o.EmployeeID) AS UniqueEmployees
FROM Orders o
JOIN OrderDetails od ON o.OrderID=od.OrderID
JOIN Products p ON od.ProductID=p.ProductID
WHERE p.ProductName IN (
'Gorgonzola Telino',
'Gnocchi di nonna Alice',
'Raclette Courdavault',
'Camembert Pierrot')
AND MONTH(o.OrderDate)=1 AND YEAR(o.OrderDate)=1997;

-- 12
SELECT DISTINCT CONCAT(e.FirstName,' ',e.LastName) AS FullName
FROM Employees e
JOIN Orders o ON e.EmployeeID=o.EmployeeID
JOIN OrderDetails od ON o.OrderID=od.OrderID
JOIN Products p ON od.ProductID=p.ProductID
WHERE p.ProductName='Tofu'
AND o.OrderDate BETWEEN '1997-01-13' AND '1997-01-30';

-- 13
SELECT DISTINCT
e.EmployeeID,
CONCAT(e.FirstName,' ',e.LastName) AS FullName,
TIMESTAMPDIFF(YEAR,e.BirthDate,CURDATE()) AS AgeYears,
TIMESTAMPDIFF(MONTH,e.BirthDate,CURDATE()) AS AgeMonths,
TIMESTAMPDIFF(DAY,e.BirthDate,CURDATE()) AS AgeDays
FROM Employees e
JOIN Orders o ON e.EmployeeID=o.EmployeeID
WHERE MONTH(o.OrderDate)=8;

-- 14
SELECT s.CompanyName, COUNT(*) AS TotalOrders
FROM Shippers s
JOIN Orders o ON s.ShipperID=o.ShipVia
GROUP BY s.CompanyName;

-- 15
SELECT s.CompanyName, SUM(od.Quantity) AS TotalProducts
FROM Shippers s
JOIN Orders o ON s.ShipperID=o.ShipVia
JOIN OrderDetails od ON o.OrderID=od.OrderID
GROUP BY s.CompanyName;

-- 16
SELECT s.ShipperID, s.CompanyName, COUNT(*) AS TotalOrders
FROM Shippers s
JOIN Orders o ON s.ShipperID=o.ShipVia
GROUP BY s.ShipperID, s.CompanyName
ORDER BY TotalOrders DESC
LIMIT 1;

-- 17
SELECT s.CompanyName, SUM(od.Quantity) AS TotalProducts
FROM Shippers s
JOIN Orders o ON s.ShipperID=o.ShipVia
JOIN OrderDetails od ON o.OrderID=od.OrderID
WHERE o.OrderDate BETWEEN '1996-08-10' AND '1998-09-20'
GROUP BY s.CompanyName
ORDER BY TotalProducts DESC
LIMIT 1;

-- 18
SELECT e.EmployeeID, CONCAT(e.FirstName,' ',e.LastName) AS FullName
FROM Employees e
WHERE e.EmployeeID NOT IN (
SELECT EmployeeID FROM Orders WHERE OrderDate='1997-04-04');

-- 19
SELECT SUM(od.Quantity) AS TotalProducts
FROM Orders o
JOIN OrderDetails od ON o.OrderID=od.OrderID
JOIN Employees e ON o.EmployeeID=e.EmployeeID
WHERE CONCAT(e.FirstName,' ',e.LastName)='Steven Buchanan';

-- 20
SELECT COUNT(*) AS TotalOrders
FROM Orders o
JOIN Employees e ON o.EmployeeID=e.EmployeeID
JOIN Shippers s ON o.ShipVia=s.ShipperID
WHERE CONCAT(e.FirstName,' ',e.LastName)='Michael Suyama'
AND s.CompanyName='Federal Shipping';

-- 21
SELECT COUNT(*) AS TotalOrders
FROM Orders o
JOIN OrderDetails od ON o.OrderID=od.OrderID
JOIN Products p ON od.ProductID=p.ProductID
JOIN Suppliers s ON p.SupplierID=s.SupplierID
WHERE s.Country IN ('UK','Germany');

-- 22
SELECT SUM(od.UnitPrice*od.Quantity*(1-od.Discount)) AS TotalAmount
FROM Suppliers s
JOIN Products p ON s.SupplierID=p.SupplierID
JOIN OrderDetails od ON p.ProductID=od.ProductID
JOIN Orders o ON od.OrderID=o.OrderID
WHERE s.CompanyName='Exotic Liquids'
AND MONTH(o.OrderDate)=1 AND YEAR(o.OrderDate)=1997;

-- 23
SELECT d.DayNum
FROM (
SELECT 1 DayNum UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5
UNION SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10
UNION SELECT 11 UNION SELECT 12 UNION SELECT 13 UNION SELECT 14 UNION SELECT 15
UNION SELECT 16 UNION SELECT 17 UNION SELECT 18 UNION SELECT 19 UNION SELECT 20
UNION SELECT 21 UNION SELECT 22 UNION SELECT 23 UNION SELECT 24 UNION SELECT 25
UNION SELECT 26 UNION SELECT 27 UNION SELECT 28 UNION SELECT 29 UNION SELECT 30
UNION SELECT 31
) d
WHERE d.DayNum NOT IN (
SELECT DAY(o.OrderDate)
FROM Orders o
JOIN OrderDetails od ON o.OrderID=od.OrderID
JOIN Products p ON od.ProductID=p.ProductID
JOIN Suppliers s ON p.SupplierID=s.SupplierID
WHERE s.CompanyName='Tokyo Traders'
AND MONTH(o.OrderDate)=1 AND YEAR(o.OrderDate)=1997
);

-- 24
SELECT e.EmployeeID, CONCAT(e.FirstName,' ',e.LastName) AS FullName
FROM Employees e
WHERE e.EmployeeID NOT IN (
SELECT o.EmployeeID
FROM Orders o
JOIN OrderDetails od ON o.OrderID=od.OrderID
JOIN Products p ON od.ProductID=p.ProductID
JOIN Suppliers s ON p.SupplierID=s.SupplierID
WHERE s.CompanyName='Ma Maison'
AND MONTH(o.OrderDate)=5
);

-- 25
SELECT s.CompanyName, SUM(od.Quantity) AS TotalProducts
FROM Shippers s
JOIN Orders o ON s.ShipperID=o.ShipVia
JOIN OrderDetails od ON o.OrderID=od.OrderID
WHERE (MONTH(o.OrderDate) IN (9,10))
AND YEAR(o.OrderDate)=1997
GROUP BY s.CompanyName
ORDER BY TotalProducts ASC
LIMIT 1;

-- 26
SELECT p.ProductID, p.ProductName
FROM Products p
WHERE p.ProductID NOT IN (
SELECT DISTINCT od.ProductID
FROM OrderDetails od
JOIN Orders o ON od.OrderID=o.OrderID
WHERE MONTH(o.ShippedDate)=8 AND YEAR(o.ShippedDate)=1997
);

-- 27
SELECT
CONCAT(e.FirstName,' ',e.LastName) AS EmployeeName,
p.ProductName
FROM Employees e
CROSS JOIN Products p
WHERE NOT EXISTS (
SELECT 1
FROM Orders o
JOIN OrderDetails od ON o.OrderID=od.OrderID
WHERE o.EmployeeID=e.EmployeeID
AND od.ProductID=p.ProductID
);

-- 28
SELECT s.CompanyName, COUNT(*) AS TotalOrders
FROM Shippers s
JOIN Orders o ON s.ShipperID=o.ShipVia
WHERE MONTH(o.OrderDate) IN (4,5,6)
AND YEAR(o.OrderDate) IN (1996,1997)
GROUP BY s.CompanyName
ORDER BY TotalOrders DESC
LIMIT 1;

-- 29
SELECT s.Country, SUM(od.Quantity) AS TotalProducts
FROM Suppliers s
JOIN Products p ON s.SupplierID=p.SupplierID
JOIN OrderDetails od ON p.ProductID=od.ProductID
JOIN Orders o ON od.OrderID=o.OrderID
WHERE YEAR(o.OrderDate)=1997
GROUP BY s.Country
ORDER BY TotalProducts DESC
LIMIT 1;

-- 30
SELECT AVG(DATEDIFF(ShippedDate,OrderDate)) AS AvgShippingDays
FROM Orders
WHERE ShippedDate IS NOT NULL;

-- 31
SELECT s.CompanyName,
AVG(DATEDIFF(o.ShippedDate,o.OrderDate)) AS AvgDays
FROM Shippers s
JOIN Orders o ON s.ShipperID=o.ShipVia
GROUP BY s.CompanyName
ORDER BY AvgDays ASC
LIMIT 1;

-- 32
SELECT
o.OrderID,
CONCAT(e.FirstName,' ',e.LastName) AS EmployeeName,
SUM(od.Quantity) AS TotalProducts,
DATEDIFF(o.ShippedDate,o.OrderDate) AS ShippingDays,
s.CompanyName
FROM Orders o
JOIN Employees e ON o.EmployeeID=e.EmployeeID
JOIN Shippers s ON o.ShipVia=s.ShipperID
JOIN OrderDetails od ON o.OrderID=od.OrderID
GROUP BY o.OrderID,e.FirstName,e.LastName,o.ShippedDate,o.OrderDate,s.CompanyName
ORDER BY ShippingDays ASC
LIMIT 1;

-- UIONS - 1
(
SELECT 
    1 AS Flag,
    o.OrderID,
    CONCAT(e.FirstName,' ',e.LastName) AS EmployeeName,
    SUM(od.Quantity) AS TotalProducts,
    DATEDIFF(o.ShippedDate, o.OrderDate) AS ShippingDays,
    s.CompanyName
FROM Orders o
JOIN Employees e ON o.EmployeeID = e.EmployeeID
JOIN Shippers s ON o.ShipVia = s.ShipperID
JOIN OrderDetails od ON o.OrderID = od.OrderID
WHERE o.ShippedDate IS NOT NULL
GROUP BY o.OrderID, e.FirstName, e.LastName, o.OrderDate, o.ShippedDate, s.CompanyName
ORDER BY ShippingDays ASC
LIMIT 1
)

UNION

(
SELECT 
    2 AS Flag,
    o.OrderID,
    CONCAT(e.FirstName,' ',e.LastName) AS EmployeeName,
    SUM(od.Quantity) AS TotalProducts,
    DATEDIFF(o.ShippedDate, o.OrderDate) AS ShippingDays,
    s.CompanyName
FROM Orders o
JOIN Employees e ON o.EmployeeID = e.EmployeeID
JOIN Shippers s ON o.ShipVia = s.ShipperID
JOIN OrderDetails od ON o.OrderID = od.OrderID
WHERE o.ShippedDate IS NOT NULL
GROUP BY o.OrderID, e.FirstName, e.LastName, o.OrderDate, o.ShippedDate, s.CompanyName
ORDER BY ShippingDays DESC
LIMIT 1
);

-- UNIONS - 2
(
SELECT 
    1 AS Flag,
    p.ProductID,
    p.ProductName,
    p.UnitPrice
FROM Products p
JOIN OrderDetails od ON p.ProductID = od.ProductID
JOIN Orders o ON od.OrderID = o.OrderID
WHERE o.OrderDate BETWEEN '1997-10-08' AND '1997-10-14'
GROUP BY p.ProductID, p.ProductName, p.UnitPrice
ORDER BY p.UnitPrice ASC
LIMIT 1
)

UNION

(
SELECT 
    2 AS Flag,
    p.ProductID,
    p.ProductName,
    p.UnitPrice
FROM Products p
JOIN OrderDetails od ON p.ProductID = od.ProductID
JOIN Orders o ON od.OrderID = o.OrderID
WHERE o.OrderDate BETWEEN '1997-10-08' AND '1997-10-14'
GROUP BY p.ProductID, p.ProductName, p.UnitPrice
ORDER BY p.UnitPrice DESC
LIMIT 1
);

-- CASE 
SELECT DISTINCT
    s.ShipperID,
    CASE
        WHEN s.ShipperID = 2 THEN 'Express Speedy'
        WHEN s.ShipperID = 3 THEN 'United Package'
        WHEN s.ShipperID = 1 THEN 'Shipping Federal'
        ELSE s.CompanyName
    END AS ShipperName
FROM Orders o
JOIN Shippers s ON o.ShipVia = s.ShipperID
WHERE o.EmployeeID IN (1,3,5,7);
