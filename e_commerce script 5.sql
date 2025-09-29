-- Task 5: SQL Joins - Queries 
USE e_commerce;
-- 1. INNER JOIN
SELECT
    C.CustomerID,
    C.CustomerName,
    O.OrderID,
    O.OrderAmount
FROM
    Customer C
INNER JOIN
    Orders O ON C.CustomerID = O.CustomerID;
    
    -- 2, left join
    USE e_commerce;
    CONCAT (C.FirstName, ' ', C.LastName) AS FullCustomerName,
    O.OrderID,
    O.OrderAmount
FROM
    Customers C
LEFT JOIN  
    Orders O ON C.CustomerID = O.CustomerID;

    DESCRIBE Customer;
DESCRIBE Orders;

-- RIGHT JOIN
   CONCAT(C.FirstName, ' ', C.LastName) AS FullCustomerName,
    O.OrderID,
    O.OrderAmount
FROM
    Customer C
RIGHT JOIN
    Orders O ON C.CustomerID = O.CustomerID;

-- FULL OUTER JOIN
    SELECT
    C.CustomerName,
    O.OrderID,
    O.OrderAmount
FROM
    Customer C
LEFT JOIN
    Orders O ON C.CustomerID = O.CustomerID

UNION
SELECT
    C.CustomerName,
    O.OrderID,
    O.OrderAmount
FROM
    Customer C
RIGHT JOIN
    Orders O ON C.CustomerID = O.CustomerID
WHERE
    C.CustomerID IS NULL;

