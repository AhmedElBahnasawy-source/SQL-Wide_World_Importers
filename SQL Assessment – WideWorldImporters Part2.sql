USE WideWorldImporters;
-- To explore all schemas in the database: 
SELECT * FROM sys.schemas;

-- 1. Display CustomerName and PhoneNumber for all customers. Hint: Sales.Customers
SELECT CustomerName,PhoneNumber FROM Sales.Customers;

-- 2. Display all products with RecommendedRetailPrice greater than 50. Hint: Warehouse.StockItems 
SELECT * FROM Warehouse.StockItems WHERE RecommendedRetailPrice > 50;

-- 3. Display customers whose names start with 'A'.Hint: Sales.Customers 
SELECT CustomerName  FROM Sales.Customers WHERE CustomerName LIKE 'A%';

-- 4. Display products priced between 10 and 20.Hint: Warehouse.StockItems 
SELECT StockItemName,UnitPrice FROM Warehouse.StockItems WHERE UnitPrice BETWEEN 10 AND 20;

-- 5. Display the top 10 most expensive products. Hint: Warehouse.StockItems 
SELECT TOP 10 StockItemName,UnitPrice FROM Warehouse.StockItems ORDER BY UnitPrice DESC; 

--6. Display all people whose EmailAddress is NULL.Hint: Application.People 
SELECT * FROM Application.People WHERE EmailAddress IS NULL;

--7. Display all orders where ExpectedDeliveryDate is later than OrderDate.Hint: Sales.Orders 
SELECT * FROM Sales.Orders WHERE ExpectedDeliveryDate > ORDERDATE;

--8. Display the first 5 customers whose names contain the letter 'e'. Hint: Sales.Customers
SELECT TOP 5 * FROM Sales.Customers WHERE CustomerName LIKE '%e%';

--9. Display CustomerName and CreditLimit where CreditLimit > 1000 ordered descending. Hint: Sales.Customers 
SELECT CustomerName, CreditLimit FROM Sales.Customers WHERE CreditLimit > 1000 ORDER BY CreditLimit DESC;

----------------------------------------------------------------------Part 2 Assignment--

USE WideWorldImporters;

--1.Orders After a Specific Date
SELECT OrderID,OrderDate,CustomerName
FROM Sales.Orders o 
JOIN Sales.Customers c
ON o.CustomerID = C.CustomerID
WHERE OrderDate > '1-1-2016'
ORDER BY OrderDate DESC;

--2.Expensive Products
SELECT StockItemName,UnitPrice
FROM Warehouse.StockItems
WHERE UnitPrice > 100
ORDER BY UnitPrice DESC;

--3.Number of Orders per Customer
SELECT c.CustomerName,
COUNT(o.OrderID)
AS NumberOfOrders
FROM Sales.Customers c
JOIN Sales.Orders o
ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerName
ORDER BY NumberOfOrders DESC;

--4.Product Price Classification
SELECT StockItemName,UnitPrice,
CASE
WHEN UnitPrice > 100 THEN 'Expensive'
WHEN UnitPrice BETWEEN 50 AND 100 THEN 'Medium'
ELSE 'Cheap'
END AS PriceCategory
FROM Warehouse.StockItems;

--5.Package Sizes Used By More Than 10 Products
SELECT TypicalWeightPerUnit,
COUNT (*)
AS NumberOfProducts
FROM Warehouse.StockItems
GROUP BY TypicalWeightPerUnit
HAVING COUNT (*) > 10
ORDER BY NumberOfProducts DESC;

--6.Stock Items and Their Last Stock Take
SELECT si.StockItemID,si.StockItemName,QuantityOnHand AS LastStockItemHoldings
FROM Warehouse.StockItems si
LEFT JOIN Warehouse.StockItemHoldings sh
ON si.ColorID = sh.StockItemID
ORDER BY si.StockItemName;

--7.Create a View for Back Orders
CREATE VIEW vwBackOrders AS;

SELECT *
FROM vwBackOrders;

SELECT OrderID,CustomerID,OrderDate,ExpectedDeliveryDate
FROM Sales.Orders
WHERE PickingCompletedWhen IS NULL;

--8.Create a View Using a Subquery
CREATE VIEW vwCustomersWithCreditLimit AS
SELECT CustomerID,CustomerName,CreditLimit
FROM Sales.Customers
WHERE CreditLimit > (SELECT MIN(CreditLimit) FROM Sales.Customers);

--9.Customer Transactions by Transaction Type
SELECT CustomerTransactionID,CustomerID,TransactionTypeName,TransactionAmount
FROM Sales.CustomerTransactions ct
JOIN Application.TransactionTypes tt
ON ct.CustomerID = tt.TransactionTypeID
WHERE ct.TransactionAmount > 100
ORDER BY ct.TransactionAmount DESC;

--10.Customers with More Than One Transaction
SELECT CustomerID,
COUNT(CustomerTransactionID) AS NumberOfTransactions
FROM Sales.CustomerTransactions
GROUP BY CustomerID
HAVING COUNT(CustomerTransactionID) > 1
ORDER BY NumberOfTransactions DESC;