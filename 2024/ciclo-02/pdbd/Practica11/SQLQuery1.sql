-- base de datos NORTHWIND

USE Northwind;

SELECT * FROM Customers
GO

CREATE OR ALTER VIEW SalesByCustomer AS
SELECT
    C.CustomerID,
    C.CompanyName AS CustomerName,
    SUM(OD.Quantity * OD.UnitPrice) AS TotalSales
FROM
    Customers C
JOIN Orders O ON C.CustomerID = O.CustomerID
JOIN [Order Details] OD ON O.OrderID = O.OrderID
GROUP BY C.CustomerID, C.CompanyName

SELECT * FROM SalesByCustomer WHERE CustomerID = 'ALFKI';
GO

CREATE OR ALTER VIEW MonthlySales AS
SELECT
    YEAR(O.OrderDate) AS YEAR,
    MONTH(O.OrderDate) as MONTH,
    SUM(OD.Quantity * OD.UnitPrice) AS TOTAL
FROM
    Orders O
JOIN [Order Details] OD ON O.OrderID = O.OrderID
GROUP BY YEAR(O.OrderDate), MONTH(O.OrderDate)
ORDER BY YEAR, MONTH
GO

SELECT * FROM MonthlySales
GO

--SP
CREATE OR ALTER PROCEDURE GetSalesByCustmoner
    @CustomerID NVARCHAR(5)
AS
BEGIN
    SELECT
        O.OrderID,
        O.OrderDate,
        OD.ProductID,
        P.ProductName,
        OD.Quantity,
        OD.UnitPrice,
        (OD.Quantity * OD.UnitPrice) AS LineTotal
    FROM
        Orders O
    JOIN
        [Order Details] OD ON O.OrderID = OD.OrderID
    JOIN
        Products P ON OD.ProductID = P.ProductID
    WHERE
     O.CustomerID = @CustomerID
    ORDER BY
        O.OrderDate;
END;


EXEC GetSalesByCustmoner @CustomerID = 'ANATR';



