-- Authors table
CREATE TABLE Authors (
    AuthorID INT PRIMARY KEY,
    AuthorName VARCHAR(100)
);

#-- Books table
CREATE TABLE Books (
    BookID INT PRIMARY KEY,
    Title VARCHAR(200),
    AuthorID INT,
    Price DECIMAL(10,2),
    FOREIGN KEY (AuthorID) REFERENCES Authors(AuthorID)
);

#-- Customers table
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100)
);

#-- Orders table
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    BookID INT,
    Quantity INT,
    OrderDate DATE,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (BookID) REFERENCES Books(BookID)
);

#INNER JOIN EXAMPLE:
#GET ALL AUTHORS AND THEIR BOOKS
SELECT a.AuthorName, b.Title
FROM Authors a
INNER JOIN Books b ON a.AuthorID = b.AuthorID;


#LEFT JOIN EXAMPLE:
#GET ALL AUTHORS AND THEIR BOOKS, INCLUDING AUTHORS WITHOUT BOOKS
SELECT a.AuthorName, b.Title
FROM Authors a
LEFT JOIN Books b ON a.AuthorID = b.AuthorID;

#JOIN ACROSS THREE TABLES EXAMPLE:
#GET ALL CUSTOMERS, THEIR ORDERS, AND THE BOOKS ORDERED
SELECT c.CustomerName, b.Title, o.OrderDate
FROM Customers c
INNER JOIN Orders o ON c.CustomerID = o.CustomerID
INNER JOIN Books b ON o.BookID = b.BookID;

#AGGREGSTION EXAMPLES:
GET TOTAL COUNT OF ALL Books:
SELECT COUNT(*) AS TotalBooks
FROM Books;

#GET THE TOTAL NUMBER OF BOOKS AUTHORED BY EACH AUTHOR GROUPED BY AUTHOR NAME:
SELECT a.AuthorName, COUNT(b.BookID) AS BookCount
FROM Authors a
LEFT JOIN Books b ON a.AuthorID = b.AuthorID
GROUP BY a.AuthorName;

#TOP CUSTOMERS BY TOTAL SPENT:
SELECT c.CustomerName, SUM(b.Price * o.Quantity) AS TotalSpent
FROM Customers c
INNER JOIN Orders o ON c.CustomerID = o.CustomerID
INNER JOIN Books b ON o.BookID = b.BookID
GROUP BY c.CustomerName
ORDER BY TotalSpent DESC
LIMIT 5;

#HAVING CLAUSE EXAMPLE:
#GET AUTHORS WITH MORE THAN 5 BOOKS
SELECT a.AuthorName, COUNT(b.BookID) AS BookCount
FROM Authors a
INNER JOIN Books b ON a.AuthorID = b.AuthorID
GROUP BY a.AuthorName
HAVING COUNT(b.BookID) > 5;

#CREATE VIEWS EXAMPLE:
CREATE VIEW CUSTOMER ORDER REPORT 
CREATE VIEW CustomerOrderReport AS
SELECT c.CustomerName, b.Title, o.OrderDate, o.Quantity
FROM Customers c
INNER JOIN Orders o ON c.CustomerID = o.CustomerID
INNER JOIN Books b ON o.BookID = b.BookID;

#QUERRYING THE VIEW:
SELECT * FROM CustomerOrderReport WHERE CustomerName = 'Alice';

#BOOK DETAILS VIEW:
CREATE VIEW BookDetails AS
SELECT b.Title, a.AuthorName
FROM Books b
INNER JOIN Authors a ON b.AuthorID = a.AuthorID;

#QUERRYING THE BOOK DETAILS VIEW:
SELECT * FROM BookDetails WHERE AuthorName = 'George Orwell';

#FOUR TABLE JOIN EXAMPLE:
#GET ALL CUSTOMERS, THEIR ORDERS, THE BOOKS ORDERED, AND THE AUTHORS
SELECT 
    c.CustomerName,       -- from Customers table
    b.Title,              -- from Books table
    a.AuthorName,         -- from Authors table
    o.OrderDate,          -- from Orders table
    o.Quantity
FROM Customers c
INNER JOIN Orders o ON c.CustomerID = o.CustomerID
INNER JOIN Books b ON o.BookID = b.BookID
INNER JOIN Authors a ON b.AuthorID = a.AuthorID;
