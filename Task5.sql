-- Task 5: SQL Joins (Inner, Left, Right, Full)
-- Database: SQLite / MySQL

-- 1. Create Customers Table
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(50),
    city VARCHAR(50)
);

-- 2. Create Orders Table
CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product VARCHAR(50),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

-- 3. Insert Sample Data into Customers
INSERT INTO Customers VALUES (1, 'Alice', 'Delhi');
INSERT INTO Customers VALUES (2, 'Bob', 'Mumbai');
INSERT INTO Customers VALUES (3, 'Charlie', 'Chennai');
INSERT INTO Customers VALUES (4, 'David', 'Kolkata');

-- 4. Insert Sample Data into Orders
INSERT INTO Orders VALUES (101, 1, 'Laptop');
INSERT INTO Orders VALUES (102, 1, 'Mouse');
INSERT INTO Orders VALUES (103, 2, 'Keyboard');
INSERT INTO Orders VALUES (104, 5, 'Monitor'); -- Orphan order (customer not present)

-----------------------------------------------------
-- 5. INNER JOIN (Only matching rows)
-----------------------------------------------------
SELECT Customers.customer_id, Customers.name, Orders.product
FROM Customers
INNER JOIN Orders
ON Customers.customer_id = Orders.customer_id;

-- Expected Output:
-- Alice | Laptop
-- Alice | Mouse
-- Bob   | Keyboard

-----------------------------------------------------
-- 6. LEFT JOIN (All customers + matching orders)
-----------------------------------------------------
SELECT Customers.customer_id, Customers.name, Orders.product
FROM Customers
LEFT JOIN Orders
ON Customers.customer_id = Orders.customer_id;

-- Expected Output:
-- Alice | Laptop
-- Alice | Mouse
-- Bob   | Keyboard
-- Charlie | NULL
-- David   | NULL

-----------------------------------------------------
-- 7. RIGHT JOIN (All orders + matching customers)
-- Note: Not supported in SQLite. Works in MySQL.
-----------------------------------------------------
SELECT Customers.customer_id, Customers.name, Orders.product
FROM Customers
RIGHT JOIN Orders
ON Customers.customer_id = Orders.customer_id;

-- Expected Output:
-- Alice | Laptop
-- Alice | Mouse
-- Bob   | Keyboard
-- NULL  | Monitor  (Orphan order, no customer)

-----------------------------------------------------
-- 8. FULL OUTER JOIN (All customers + all orders)
-- Not directly supported in MySQL/SQLite → use UNION
-----------------------------------------------------
SELECT Customers.customer_id, Customers.name, Orders.product
FROM Customers
LEFT JOIN Orders
ON Customers.customer_id = Orders.customer_id

UNION

SELECT Customers.customer_id, Customers.name, Orders.product
FROM Customers
RIGHT JOIN Orders
ON Customers.customer_id = Orders.customer_id;

-- Expected Output:
-- Alice | Laptop
-- Alice | Mouse
-- Bob   | Keyboard
-- Charlie | NULL
-- David   | NULL
-- NULL    | Monitor
