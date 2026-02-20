CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100),
    city VARCHAR(50)
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product VARCHAR(100),
    amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);
INSERT INTO Customers VALUES
(1, 'Sangeetha', 'Chennai'),
(2, 'Meena', 'Bangalore'),
(3, 'Arjun', 'Delhi');

INSERT INTO Orders VALUES
(101, 1, 'Laptop', 55000.00),
(102, 2, 'Shoes', 2500.00),
(103, 1, 'Phone', 15000.00),
(104, 4, 'Book', 500.00); -- Note: customer_id 4 doesn’t exist
-- 1. INNER JOIN (only matching rows)
SELECT c.name, o.product, o.amount
FROM Customers c
INNER JOIN Orders o ON c.customer_id = o.customer_id;

-- 2. LEFT JOIN (all customers, even if no orders)
SELECT c.name, o.product, o.amount
FROM Customers c
LEFT JOIN Orders o ON c.customer_id = o.customer_id;

-- 3. RIGHT JOIN (all orders, even if no matching customer)
SELECT c.name, o.product, o.amount
FROM Customers c
RIGHT JOIN Orders o ON c.customer_id = o.customer_id;

-- 4. FULL OUTER JOIN (all customers + all orders)
SELECT c.name, o.product, o.amount
FROM Customers c
FULL OUTER JOIN Orders o ON c.customer_id = o.customer_id;

