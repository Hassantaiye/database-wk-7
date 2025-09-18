-- QUESTION 1: Create a temporary table to handle the split
WITH split_products AS (
    SELECT 
        OrderID,
        CustomerName,
        TRIM(value) AS Product
    FROM ProductDetail
    CROSS APPLY STRING_SPLIT(Products, ',')
)

-- Final query to get 1NF compliant data
SELECT 
    OrderID,
    CustomerName,
    Product
FROM split_products
ORDER BY OrderID, Product;

-- QUESTION 2: Create Orders table (removes partial dependency)
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerName VARCHAR(100)
);

-- Insert data into Orders table
INSERT INTO Orders (OrderID, CustomerName)
SELECT DISTINCT OrderID, CustomerName
FROM OrderDetails;

-- Create OrderItems table
CREATE TABLE OrderItems (
    OrderID INT,
    Product VARCHAR(100),
    Quantity INT,
    PRIMARY KEY (OrderID, Product),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
);

-- Insert data into OrderItems table
INSERT INTO OrderItems (OrderID, Product, Quantity)
SELECT OrderID, Product, Quantity
FROM OrderDetails;

-- Verify the 2NF structure
SELECT 'Orders Table:' AS TableName;
SELECT * FROM Orders ORDER BY OrderID;

SELECT 'OrderItems Table:' AS TableName;
SELECT * FROM OrderItems ORDER BY OrderID, Product;
