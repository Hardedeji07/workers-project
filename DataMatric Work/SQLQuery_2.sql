-- STORE DATABASE
CREATE TABLE CustomerTable(
    Cust_ID INT PRIMARY KEY NOT NULL,
    Cust_Name VARCHAR(20) NOT NULL,
    Cust_Location VARCHAR(20) NOT NULL
)

CREATE TABLE Product_Table(
  Product_ID INT PRIMARY KEY NOT NULL,
  Product_Name VARCHAR(20) NOT NULL,
  Product_Price INT NOT NULL
)

CREATE TABLE Orders_Table(
    Order_ID INT PRIMARY KEY NOT NULL,
    Order_Date DATE NOT NULL,
    Cust_ID INT NOT NULL,
    Product_ID INT NOT NULL,
    FOREIGN KEY (Cust_ID) REFERENCES CustomerTable(Cust_ID),
    FOREIGN KEY (Product_ID) REFERENCES Product_Table(Product_ID)
)

SELECT * FROM CustomerTable
SELECT * FROM Product_Table
SELECT * FROM Orders_Table