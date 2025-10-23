-- ======================
-- TABLE: AGENTS
-- ======================

CREATE TABLE AGENTS (	
    AGENT_CODE VARCHAR(6) NOT NULL PRIMARY KEY, 
  	AGENT_NAME VARCHAR(40), 
  	WORKING_AREA VARCHAR(35), 
  	COMMISSION DECIMAL(4,2), 
  	PHONE_NO VARCHAR(15), 
  	COUNTRY VARCHAR(25) 
);

INSERT INTO AGENTS VALUES
('A001', 'Subbarao', 'Bangalore', 0.14, '077-12346674', 'India'),
('A002', 'Mukesh', 'Mumbai', 0.11, '029-12358964', 'India'),
('A003', 'Alex', 'London', 0.13, '075-12458969', 'UK'),
('A004', 'Ivan', 'Toronto', 0.15, '008-22544166', 'Canada'),
('A005', 'Anderson', 'Brisbane', 0.13, '045-21447739', 'Australia'),
('A006', 'McDen', 'London', 0.15, '078-22255588', 'UK'),
('A007', 'Ramasundar', 'Bangalore', 0.15, '077-25814763', 'India'),
('A008', 'Alford', 'New York', 0.12, '044-25874365', 'USA'),
('A009', 'Benjamin', 'Hampshire', 0.11, '008-22536178', 'UK'),
('A010', 'Santakumar', 'Chennai', 0.14, '007-22388644', 'India'),
('A011', 'Ravi Kumar', 'Bangalore', 0.15, '077-45625874', 'India'),
('A012', 'Lucida', 'San Jose', 0.12, '044-52981425', 'USA'),
('A013', 'Daniel', 'Paris', 0.13, '033-45678912', 'France'),
('A014', 'Sophia', 'Berlin', 0.12, '049-99887766', 'Germany'),
('A015', 'John Smith', 'Chicago', 0.14, '001-98765432', 'USA'),
('A016', 'Akira', 'Tokyo', 0.15, '081-12345678', 'Japan'),
('A017', 'Carlos', 'Madrid', 0.11, '034-44556677', 'Spain'),
('A018', 'Emma', 'Sydney', 0.13, '061-88889999', 'Australia'),
('A019', 'Hussein', 'Dubai', 0.12, '971-66778899', 'UAE'),
('A020', 'Maria', 'Rome', 0.14, '039-33445566', 'Italy');



-- ======================
-- TABLE: CUSTOMER
-- ======================
CREATE TABLE CUSTOMER (
  CUST_CODE VARCHAR(6) NOT NULL PRIMARY KEY, 
	CUST_NAME VARCHAR(40) NOT NULL,  
	CUST_CITY CHAR(35), 
	WORKING_AREA VARCHAR(35) NOT NULL, 
	CUST_COUNTRY VARCHAR(20) NOT NULL,  
	GRADE INT, 
	OPENING_AMT INT NOT NULL, 
	RECEIVE_AMT INT NOT NULL, 
	PAYMENT_AMT INT NOT NULL, 
	OUTSTANDING_AMT INT NOT NULL, 
	PHONE_NO VARCHAR(17) NOT NULL, 
	AGENT_CODE VARCHAR(6) NOT NULL,
	FOREIGN KEY (AGENT_CODE) REFERENCES AGENTS(AGENT_CODE)
);

INSERT INTO CUSTOMER VALUES
('C00001','Micheal','New York','New York','USA',2,3000,5000,2000,6000,'111-111111','A008'),
('C00002','Bolt','New York','New York','USA',3,5000,7000,9000,3000,'111-222222','A008'),
('C00003','Martin','Toronto','Toronto','Canada',2,8000,7000,7000,8000,'222-111111','A004'),
('C00004','Winston','Brisbane','Brisbane','Australia',1,5000,8000,7000,6000,'222-333333','A005'),
('C00005','Sasikant','Mumbai','Mumbai','India',1,7000,11000,7000,11000,'333-111111','A002'),
('C00006','Shilton','Toronto','Toronto','Canada',1,10000,7000,6000,11000,'333-222222','A004'),
('C00007','Ramanathan','Chennai','Chennai','India',1,7000,11000,9000,9000,'444-111111','A010'),
('C00008','Karolina','Toronto','Toronto','Canada',1,7000,7000,9000,5000,'444-222222','A004'),
('C00009','Ramesh','Mumbai','Mumbai','India',3,8000,7000,3000,12000,'555-111111','A002'),
('C00010','Charles','Hampshire','Hampshire','UK',3,6000,4000,5000,5000,'555-222222','A009'),
('C00011','Sundariya','Chennai','Chennai','India',3,7000,11000,7000,11000,'666-111111','A010'),
('C00012','Steven','San Jose','San Jose','USA',1,5000,7000,9000,3000,'666-222222','A012'),
('C00013','Holmes','London','London','UK',2,6000,5000,7000,4000,'777-111111','A003'),
('C00014','Rangarappa','Bangalore','Bangalore','India',2,8000,11000,7000,12000,'777-222222','A001'),
('C00015','Stuart','London','London','UK',1,6000,8000,3000,11000,'888-111111','A003'),
('C00016','Venkatpati','Bangalore','Bangalore','India',2,8000,11000,7000,12000,'888-222222','A007'),
('C00017','Srinivas','Bangalore','Bangalore','India',2,8000,4000,3000,9000,'999-111111','A007'),
('C00018','Fleming','Brisbane','Brisbane','Australia',2,7000,7000,9000,5000,'999-222222','A005'),
('C00019','Yearannaidu','Chennai','Chennai','India',1,8000,7000,7000,8000,'101-111111','A010'),
('C00020','Albert','New York','New York','USA',3,5000,7000,6000,6000,'101-222222','A008'),
('C00021','Jacks','Brisbane','Brisbane','Australia',1,7000,7000,7000,7000,'202-111111','A005'),
('C00022','Avinash','Mumbai','Mumbai','India',2,7000,11000,9000,9000,'202-222222','A002'),
('C00023','Karl','London','London','UK',0,4000,6000,7000,3000,'303-111111','A006'),
('C00024','Cook','London','London','UK',2,4000,9000,7000,6000,'303-222222','A006'),
('C00025','Ravindran','Bangalore','Bangalore','India',2,5000,7000,4000,8000,'404-111111','A011'),
('C00026','Sophia','Berlin','Berlin','Germany',2,6000,7000,4000,9000,'505-111111','A014'),
('C00027','Daniel','Paris','Paris','France',1,4000,5000,2000,7000,'505-222222','A013'),
('C00028','Hussein','Dubai','Dubai','UAE',3,10000,9000,8000,12000,'606-111111','A019'),
('C00029','Emma','Sydney','Sydney','Australia',1,5000,6000,3000,8000,'606-222222','A018'),
('C00030','Akira','Tokyo','Tokyo','Japan',2,7000,9000,4000,10000,'707-111111','A016');



-- ======================
-- TABLE: ORDERS
-- ======================
CREATE TABLE ORDERS (
  ORD_NUM INT NOT NULL PRIMARY KEY, 
	ORD_AMOUNT INT NOT NULL, 
	ADVANCE_AMOUNT INT NOT NULL, 
	ORD_DATE DATE NOT NULL, 
	CUST_CODE  VARCHAR(6) NOT NULL,
	AGENT_CODE VARCHAR(6) NOT NULL REFERENCES AGENTS, 
	ORD_DESCRIPTION VARCHAR(60) NOT NULL,
	FOREIGN KEY (CUST_CODE) REFERENCES CUSTOMER, 
	FOREIGN KEY (AGENT_CODE) REFERENCES AGENTS	
);

INSERT INTO ORDERS VALUES
(200100,1000,600,'2008-08-01','C00013','A003','SOD'),
(200101,3000,1000,'2008-07-15','C00001','A008','SOD'),
(200102,2000,300,'2008-05-25','C00012','A012','SOD'),
(200103,1500,700,'2008-05-15','C00021','A005','SOD'),
(200104,1500,500,'2008-03-13','C00006','A004','SOD'),
(200105,2500,500,'2008-07-18','C00025','A011','SOD'),
(200106,2500,700,'2008-04-20','C00005','A002','SOD'),
(200107,4500,900,'2008-08-30','C00007','A010','SOD'),
(200108,4000,600,'2008-02-15','C00008','A004','SOD'),
(200109,3500,800,'2008-07-30','C00011','A010','SOD'),
(200110,3000,500,'2008-04-15','C00019','A010','SOD'),
(200111,1000,300,'2008-07-10','C00020','A008','SOD'),
(200112,2000,400,'2008-05-30','C00016','A007','SOD'),
(200113,4000,600,'2008-06-10','C00022','A002','SOD'),
(200114,3500,2000,'2008-08-15','C00002','A008','SOD'),
(200115,2800,500,'2008-08-17','C00009','A002','SOD'),
(200116,500,100,'2008-07-13','C00010','A009','SOD'),
(200117,800,200,'2008-10-20','C00014','A001','SOD'),
(200118,500,100,'2008-07-20','C00023','A006','SOD'),
(200119,4000,700,'2008-09-16','C00007','A010','SOD'),
(200120,500,100,'2008-07-20','C00009','A002','SOD'),
(200121,1500,600,'2008-09-23','C00008','A004','SOD'),
(200122,2500,400,'2008-09-16','C00003','A004','SOD'),
(200123,500,100,'2008-09-16','C00022','A002','SOD'),
(200124,500,100,'2008-06-20','C00017','A007','SOD'),
(200125,2000,600,'2008-10-10','C00018','A005','SOD'),
(200126,500,100,'2008-06-24','C00022','A002','SOD'),
(200127,2500,400,'2008-07-20','C00015','A003','SOD'),
(200128,3500,1500,'2008-07-20','C00009','A002','SOD'),
(200129,2500,500,'2008-07-20','C00024','A006','SOD'),
(200130,2500,400,'2008-07-30','C00025','A011','SOD'),
(200131,900,150,'2008-08-26','C00012','A012','SOD'),
(200132,2200,400,'2008-09-05','C00026','A014','SOD'),
(200133,1200,400,'2008-06-29','C00009','A002','SOD'),
(200134,4200,1800,'2008-09-25','C00004','A005','SOD'),
(200135,2000,800,'2008-09-16','C00007','A010','SOD'),
(200136,5000,2000,'2008-09-18','C00027','A013','SOD'),
(200137,7000,3000,'2008-10-05','C00028','A019','SOD'),
(200138,6000,2500,'2008-09-10','C00029','A018','SOD'),
(200139,8000,3500,'2008-08-25','C00030','A016','SOD');




-- -- 🔹 AGENTS Table Queries

-- List all agents working in London.
SELECT * FROM AGENTS WHERE WORKING_AREA = 'London';

-- Find the agent with the highest commission.
SELECT * FROM AGENTS WHERE COMMISSION = (SELECT MAX(COMMISSION) FROM AGENTS);

-- Display the number of agents in each country.
SELECT COUNTRY, COUNT(*) AS NUM_AGENTS FROM AGENTS GROUP BY COUNTRY;

-- Retrieve all agents whose commission is greater than 0.13.
SELECT  *  FROM AGENTS WHERE COMMISSION > 0.13

-- Find the agent names and their phone numbers who are from the USA
SELECT AGENT_NAME, PHONE_NO FROM AGENTS WHERE COUNTRY = 'USA';








-- -- 🔹 CUSTOMER Table Queries

-- Retrieve all customers from Bangalore.
SELECT * FROM CUSTOMER WHERE CUST_CITY = 'Bangalore'

-- Find customers who have an opening amount greater than 8000.
SELECT * FROM CUSTOMER WHERE OPENING_AMT > 8000

-- List all customers and their outstanding amounts in descending order.
SELECT CUST_NAME, OUTSTANDING_AMT FROM CUSTOMER ORDER BY OUTSTANDING_AMT DESC 

-- Find the average opening amount of customers in India.
SELECT CUST_NAME, AVG(OPENING_AMT) AS OPENING_AMT, CUST_CITY FROM customer
WHERE CUST_COUNTRY = 'India'
GROUP BY CUST_NAME, CUST_COUNTRY
ORDER BY OPENING_AMT DESC


-- Display customer names along with their corresponding agent names.
SELECT CUST_NAME, AGENT_CODE FROM CUSTOMER


Assignment1

-- Retrieve all customers whose working area is either New York, Mumbai, or San Jose.
 SELECT * FROM CUSTOMER WHERE WORKING_AREA IN ('New York', 'Mumbai', 'San Jose');

-- Retrieve all customers whose working area is either USA or Canada.
 SELECT * FROM CUSTOMER WHERE CUST_COUNTRY IN ('USA', 'Canada');

-- Retrieve all customers who have an opening amount greater than 5000.
SELECT * FROM CUSTOMER WHERE OPENING_AMT > 5000;

-- Display customer names, working area, and opening amount, ordered by opening amount (highest first).
SELECT CUST_NAME, WORKING_AREA, OPENING_AMT FROM CUSTOMER ORDER BY OPENING_AMT DESC;

-- Display customer name, working area, and outstanding amount, ordered by outstanding amount (highest first).
SELECT CUST_NAME, WORKING_AREA, OUTSTANDING_AMT FROM CUSTOMER ORDER BY OUTSTANDING_AMT DESC;

-- Retrieve all customers who are from New York.
SELECT * FROM CUSTOMER WHERE CUST_CITY = 'New York';


-- Find the average outstanding amount of customers in the USA.
SELECT AVG(OUTSTANDING_AMT) AS AVG_OUTSTANDING FROM CUSTOMER WHERE CUST_COUNTRY = 'USA';

-- Find the total sum of received amount and payment amount for all customers.
SELECT SUM(RECEIVE_AMT) AS TOTAL_RECEIVED, SUM(PAYMENT_AMT) AS TOTAL_PAYMENT FROM CUSTOMER;

-- Display customer name, working area, opening amount, receive amount, and payment amount, ordered by opening amount (highest first).
SELECT CUST_NAME, WORKING_AREA, OPENING_AMT, RECEIVE_AMT, PAYMENT_AMT FROM CUSTOMER ORDER BY OPENING_AMT DESC;

-- Retrieve the top 3 customers with the highest payment amount.
SELECT TOP (3) * FROM CUSTOMER ORDER BY PAYMENT_AMT DESC 

-- Retrieve the top 3 working areas with the highest total payment amount.
SELECT TOP(3) WORKING_AREA FROM CUSTOMER ORDER BY PAYMENT_AMT DESC





-- LEFT JOIN
--- What agent brought the customer that has the highest openinng amount?
SELECT CUSTOMER.CUST_NAME, CUSTOMER.OPENING_AMT, AGENTS.AGENT_NAME
FROM CUSTOMER LEFT JOIN AGENTS ON AGENTS.AGENT_CODE = CUSTOMER.AGENT_CODE
ORDER BY OPENING_AMT DESC

--- show the country of the customer that has the highest order amount
SELECT CUSTOMER.CUST_COUNTRY, CUSTOMER.CUST_NAME, ORDERS.ORD_AMOUNT
FROM ORDERS
JOIN CUSTOMER ON ORDERS.CUST_CODE = CUSTOMER.CUST_CODE
WHERE ORDERS.ORD_AMOUNT = (SELECT MAX(ORD_AMOUNT) FROM ORDERS);

--- Who is our best customer (Total of all amounts less outstanding), what date did he purchase, and who is their agent?
SELECT CUSTOMER.CUST_NAME, 
       (CUSTOMER.OPENING_AMT + CUSTOMER.RECEIVE_AMT + CUSTOMER.PAYMENT_AMT - CUSTOMER.OUTSTANDING_AMT) AS NET_TOTAL,
       ORDERS.ORD_DATE, AGENTS.AGENT_NAME
FROM CUSTOMER
JOIN ORDERS ON CUSTOMER.CUST_CODE = ORDERS.CUST_CODE
JOIN AGENTS ON CUSTOMER.AGENT_CODE = AGENTS.AGENT_CODE
ORDER BY NET_TOTAL DESC

--- The customer that has the lowest amount and the customer that has the highest grade, are they the same?
SELECT 
  (SELECT CUST_NAME FROM CUSTOMER WHERE OPENING_AMT = (SELECT MIN(OPENING_AMT) FROM CUSTOMER)) AS LOWEST_AMOUNT_CUSTOMER,
  (SELECT CUST_NAME FROM CUSTOMER WHERE GRADE = (SELECT MAX(GRADE) FROM CUSTOMER)) AS HIGHEST_GRADE_CUSTOMER;

--- show the country of the customer that has the highest order amount
SELECT CUSTOMER.CUST_COUNTRY
FROM ORDERS
JOIN CUSTOMER ON ORDERS.CUST_CODE = CUSTOMER.CUST_CODE
WHERE ORDERS.ORD_AMOUNT = (SELECT MAX(ORD_AMOUNT) FROM ORDERS);
