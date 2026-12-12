# SQL Assessment – Wide World Importers 

USE WideWorldImporters;

-- To explore all schemas in the database: 

SELECT * FROM sys.schemas;

# Assessment Questions Part 1 

# 1. Display CustomerName and PhoneNumber for all customers. 

Hint: Sales.Customers 

SELECT CustomerName,PhoneNumber FROM Sales.Customers;

# 2. Display all products with RecommendedRetailPrice greater than 50. 

Hint: Warehouse.StockItems 

SELECT * FROM Warehouse.StockItems WHERE RecommendedRetailPrice > 50;

# 3. Display customers whose names start with 'A'. 

Hint: Sales.Customers 

SELECT CustomerName  FROM Sales.Customers WHERE CustomerName LIKE 'A%';

# 4. Display products priced between 10 and 20. 

Hint: Warehouse.StockItems 

SELECT StockItemName,UnitPrice FROM Warehouse.StockItems WHERE UnitPrice BETWEEN 10 AND 20;

# 5. Display the top 10 most expensive products. 

Hint: Warehouse.StockItems 

SELECT TOP 10 StockItemName,UnitPrice FROM Warehouse.StockItems ORDER BY UnitPrice DESC; 

# 6. Display all people whose EmailAddress is NULL. 

Hint: Application.People 

SELECT * FROM Application.People WHERE EmailAddress IS NULL;

# 7. Display all orders where ExpectedDeliveryDate is later than OrderDate. 

Hint: Sales.Orders 

SELECT * FROM Sales.Orders WHERE ExpectedDeliveryDate > ORDERDATE;

# 8. Display the first 5 customers whose names contain the letter 'e'. 

Hint: Sales.Customers 

SELECT TOP 5 * FROM Sales.Customers WHERE CustomerName LIKE '%e%';

# 9. Display CustomerName and CreditLimit where CreditLimit > 1000 ordered descending. 

Hint: Sales.Customers 

SELECT CustomerName, CreditLimit FROM Sales.Customers WHERE CreditLimit > 1000 ORDER BY CreditLimit DESC;

# Assessment Questions Part 2 

# Question 1 - Orders After a Specific Date 

Available Table(s): 

· Sales.Orders 

. Sales.Customers 

Scenario: 

The sales manager wants to review all orders placed after January 1, 2016. 

Display: 

- OrderID

- OrderDate

- CustomerName 

Sort the results by OrderDate (newest first). 

SELECT OrderID,OrderDate,CustomerName FROM Sales.Orders o JOIN Sales.Customers c ON o.CustomerID = C.CustomerID WHERE OrderDate > '1-1 2016' ORDER BY OrderDate DESC;

# Question 2 - Expensive Products 

Available Table(s): 

. Warehouse.StockItems 

Scenario: 

The warehouse manager wants to see all products that cost more than 100. 

Display: 

- StockItemName

- UnitPrice 

Sort by UnitPrice from highest to lowest. 

SELECT StockItemName,UnitPrice FROM Warehouse.StockItems WHERE UnitPrice > 100 ORDER BY UnitPrice DESC;

# Question 3 - Number of Orders per Customer 

Available Table(s): 

. Sales.Customers 

. Sales.Orders 

Scenario: 

The sales manager wants to know how many orders each customer has placed. 

Display: 

- CustomerName 

- NumberOfOrders 

Sort the results from highest to lowest. 

SELECT c.CustomerName,COUNT(o.OrderID) AS NumberOfOrders FROM Sales.Customers c JOIN Sales.Orders o ON c.CustomerID = o.CustomerID GROUP BY c.CustomerName ORDER BY NumberOfOrders DESC;

# Question 4 - Product Price Classification 

Available Table(s): 

. Warehouse.StockItems 

Scenario: 

The purchasing department wants to classify products based on their Unit Price. 

Categories: 

- Expensive (>100) 

- Medium (50-100) 

- Cheap (<50) 

Display: 

- StockItemName 

- UnitPrice 

- PriceCategory 

SELECT StockItemName,UnitPrice,CASE WHEN UnitPrice > 100 THEN 'Expensive' WHEN UnitPrice BETWEEN 50 AND 100 THEN 'Medium' ELSE 'Cheap' END AS PriceCategory FROM Warehouse.StockItems;

# Question 5 - Package Sizes Used by More Than 10 Products 

Available Table(s): 

. Warehouse.StockItems 

Scenario: 

The warehouse manager wants to know which package sizes are used by more than 10 products. 

Display: 

- TypicalWeightPerUnit 

- NumberOfProducts 

Only show package sizes that are used by more than 10 products. 

Sort by the number of products in descending order. 

SELECT TypicalWeightPerUnit,COUNT (*) AS NumberOfProducts FROM Warehouse.StockItems GROUP BY TypicalWeightPerUnit HAVING COUNT (*) > 10 ORDER BY NumberOfProducts DESC;

# Question 6 - Stock Items and Their Last Stock Take 

Available Table(s): 

. Warehouse.StockItems 

. Warehouse.StockItemHoldings 

Scenario: 

The warehouse manager wants to review all stock items and their latest stock take quantity. 

Some stock items may not have a stock take record yet, but they should still appear in the report. 

Display: 

- StockItemID 

- StockItemName 

- LastStocktakeQuantity 

Sort by StockItemName. 

SELECT si.StockItemID,si.StockItemName,QuantityOnHand AS LastStockItemHoldings FROM Warehouse.StockItems si LEFT JOIN Warehouse.StockItemHoldings sh ON si.ColorID = sh.StockItemID ORDER BY si.StockItemName;

# Question 7 - Create a View for Back Orders 

Available Table(s): 

. Sales.Orders 

Scenario: 

The sales manager wants a quick report that shows only the orders that are still waiting to be fulfilled. 

Create a view named vwBackOrders. 

Display: 

- OrderID 

- CustomerID 

- OrderDate 

- ExpectedDeliveryDate 

Only include orders where PickingCompletedWhen IS NULL. 

CREATE VIEW vwBackOrders AS; SELECT * FROM vwBackOrders; SELECT OrderID,CustomerID,OrderDate,ExpectedDeliveryDate FROM Sales.Orders WHERE PickingCompletedWhen IS NULL;

# Question 8 - Create a View Using a Subquery 

Available Table(s): 

. Sales.Customers 

Scenario: 

The sales manager wants a reusable view that contains customers whose CreditLimit is greater than the minimum CreditLimit among all customers. 

Create a view named vwCustomersWithCreditLimit. 

Display: 

- CustomerID 

- CustomerName 

- CreditLimit 

Only include customers whose CreditLimit is greater than the minimum CreditLimit. 

CREATE VIEW vwCustomersWithCreditLimit AS SELECT CustomerID,CustomerName,CreditLimit FROM Sales.Customers WHERE CreditLimit > (SELECT MIN(CreditLimit) FROM Sales.Customers);

# Question 9 - Customer Transactions by Transaction Type 

Available Table(s): 

. Sales.CustomerTransactions 

. Application.TransactionTypes 

Scenario: 

The finance manager wants to review customer transactions along with their transaction type. 

Display: 

- CustomerTransactionID 

- CustomerID 

- TransactionTypeName 

- TransactionAmount 

Only include transactions where TransactionAmount is greater than 100. 

Sort by TransactionAmount in descending order 

* SELECT CustomerTransactionID,CustomerID,TransactionTypeName,TransactionAmount FROM Sales.CustomerTransactions ct JOIN Application.TransactionTypes tt ON ct.CustomerID = tt.TransactionTypeID WHERE ct.TransactionAmount > 100 ORDER BY ct.TransactionAmount DESC;

# Question 10 - Customers with More Than One Transaction 

Available Table(s): 

. Sales.CustomerTransactions 

Scenario: 

The finance manager wants to identify customers who have made more than one transaction. 

Display: 

- CustomerID 

- NumberOfTransactions 

Only show customers with more than one transaction. 

Sort by NumberOfTransactions in descending order. 

*SELECT CustomerID, COUNT(CustomerTransactionID) AS NumberOfTransactions FROM Sales.CustomerTransactions GROUP BY CustomerID HAVING COUNT(CustomerTransactionID) > 1 ORDER BY NumberOfTransactions DESC;
