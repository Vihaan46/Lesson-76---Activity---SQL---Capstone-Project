CREATE TABLE IF NOT EXISTS Salesman (
    SALESMAN_ID TEXT PRIMARY KEY,
    NAME TEXT NOT NULL,
    CITY TEXT NOT NULL,
    COMMISSION TEXT NOT NULL
);

INSERT INTO Salesman(SALESMAN_ID, NAME, CITY, COMMISSION) VALUES
("5001", "James Hoog", "New York", "0.15"),
("5002", "Nail Knite", "Paris", "0.13"),
("5005", "Pit Alex", "London", "0.11"),
("5007", "Mc Lyon", "Paris", "0.14"),
("5003", "Paul Adam", "Rome", "0.13");

CREATE TABLE IF NOT EXISTS Customer (
    CUSTOMER_ID TEXT,
    NAME TEXT PRIMARY KEY,
    CITY TEXT NOT NULL,
    GRADE TEXT NOT NULL,
    SALESMAN_ID TEXT
);

INSERT INTO Customer(CUSTOMER_ID, NAME, CITY, GRADE, Salesman_id) VALUES
("3002", "Nick Rimando", "New York", "100", "5001"),
("3007", "Brad Davis", "New York", "200", "5001"),
("3005", "Graham Zusi", "California", "200", "5002"),
("3008", "Julian green", "London", "300", "5002"),
("3004", "fabian Johnson", "Paris", "300", "5006"),
("3009", "Geoff Cameron", "Berlin", "100", "5003"),
("3003", "Jozy Altidor", "Moscow", "200", "5007");

CREATE TABLE IF NOT EXISTS Orders (
    ORD_NO TEXT PRIMARY KEY,
    PURCHASE_AMT TEXT,
    ORD_DATE TEXT,
    CUSTOMER_ID TEXT,
    SALESMAN_ID TEXT
);

INSERT INTO Orders(ORD_NO, PURCHASE_AMT, ORD_DATE, CUSTOMER_ID, SALESMAN_ID) VALUES
("70001", "150.5", "2012-10-05", "3005", "5002"),
("70009", "270.65", "2012-19-10", "3001", "5001"),
("70002", "65.26", "2012-10-05", "3002", "5003"),
("70004", "110.5150.5", "2012-08-17", "3009", "5007"),
("70005", "948.5", "2012-09-10", "3005", "5005");

SELECT Customer.NAME, Salesman.NAME, Salesman.CITY FROM Customer JOIN SALESMAN ON Customer.city = Salesman.city;

SELECT Customer.NAME, Salesman.NAME FROM Customer JOIN SALESMAN ON Customer.SALESMAN_ID = Salesman.SALESMAN_ID;

SELECT Orders.ORD_NO, Customer.CUSTOMER_NAME, Orders.CUSTOMER_ID, order.SALESMAN_ID FROM Orders 
JOIN Customer ON Orders.CUSTOMER_ID = Customer.CUSTOMER_ID
JOIN Customer ON Orders.SALESMAN_ID = Customer.CUSTOMER_ID
WHERE Customer.CITY <> Salesmen.CITY;

SELECT Orders.ORD_NO, Customer.CUSTOMER_NAME FROM ORDERS
JOIN Customer ON Orders.CUSTOMER_ID = Customer.CUSTOMER_ID

SELECT Customer.CUSTOMER_NAME AS "Customer", CUSTOMER.GRADE as "Grade" FROM Orders
JOIN Salesman ON Orders.SALESMAN_ID = Salesman.SALESMAN_ID
JOIN Customer ON Orders.SALESMAN_ID = Customer.CUSTOMER_ID
WHERE Customer.grade IS NOT NULL;

SELECT Customer.CUSTOMER_NAME ASD "Customer",
Customer.CITY AS "City",
Salesman.NAME AS "Salesman"

SELECT Customer.CUSTOMER_NAME AS "Customer",
Customer.CITY AS "City",
Salesman.NAME AS "Salesman",
Salesman.Commission
FROM Customer
JOIN Salesman ON Customer.SALESMAN_ID = Salesman.SALESMAN_ID
WHERE Salesman.commission BETWEEN 0.12 AND 0.14;

SELECT Orders.ORD_NO, Customer.CUSTOMER_NAME, Salesman.COMMISSION AS "Commission&", Orders.PURCHASE_AMT * Salesman.COMISSION AS "Commission"
FROM Orders
JOIN Salesman ON Orders.SALESMAN_ID = Salesman.SALESMAN_ID
JOIN Customer ON Orders.SALESMAN_ID = Customer.CUSTOMER_ID
WHERE Customer.grade >= 200;

SELECT * FRO MCustomer
JOIN Orders ON Customer.CUSTOMER_ID = Orders.CUSTOMER_ID
WHERE Orders.ORD_DATE = '2012-10-05'
