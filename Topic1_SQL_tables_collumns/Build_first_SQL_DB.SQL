CREATE TABle Authors  (
    Author_id INT PRIMSRY KEY AUTO INCREMENT,
    Author_name VARCHAR (60),
);
CREATE TABLE Books  (
    Book_id INT PRIMARY KEY AUTO INCREMENT,
    Book_title VARCHAR (100),
    Author_id INT FOREIGN KEY,
    FOREIGN KEY (Author_id) REFERENCES Authors(Author_id
);
)