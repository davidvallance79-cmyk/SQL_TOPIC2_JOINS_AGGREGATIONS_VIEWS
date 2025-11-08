#What is the difference between DDL and DML?
#differebce between DDL and DML - DDL is used to create and modify the structure of the schema / database,  DML Is used to enter and modify data within the structure of the schema/db
#examples of DDL (data definition language) - CREATE, ALTER, DROP
#examples of DML (data manipulation language) - INSERT, UPDATE, DELETE, SELECT

#Write the SQL statement to create a table named Employees with columns EmployeeID (integer) and FirstName (text up to 50 characters).

CREATE TABLE Employees   (
    EmployeeID INT PRIMSRY KEY AUTO INCREMENT,
    EmployeeFirstName  VARCHAR (50),

#Write the SQL statement to add a LastName column to the Employees

ALTER TABLE Employees (
    ADD EmployeeSurname VARCHAR (50),
);

#Write the SQL statement to delete the Employees

DELETE TABLE Employees  ();

#What does the TRUNCATE TABLE command do, and how is it different from DELETE?

#TRUNCATE is the command used to delete all data with in a column, table but will not delete the actual structure of the table or column or database 
#DELETE will delete specific rows, columns, tables or databases. it deletes both the data and the structure.

#Categorize the following commands: UPDATE, REVOKE, CREATE, ROLLBACK.
#DDL  = CREATE DML = UPDATE ROLLBACK DCL = REVOKE

#Write a CREATE TABLE statement for a Movies table with columns for ID, title, release year, and director. Choose appropriate data types.


CREATE TABLE Movies  (
    moviesID INT PRIMARY KEY AUTO_INCREMENT,
    movieTitle VARCHAR (100),
    releaseDate  YEAR (4),
    director VARCHAR (75),
);

#Write an ALTER TABLE statement to add a Genre column to your Movies

ALTER TABLE Movies
ADD genre VARCHAR (50),
);
 
 