SELECT * from CUSTOMER


-- Sub-Queries
-- This is a query inside another query

-- 1 Find all customers whose grade is above the average grade.
SELECT CUST_NAME, GRADE FROM CUSTOMER
WHERE GRADE > (SELECT AVG(GRADE) FROM CUSTOMER)
ORDER BY GRADE DESC

-- Find customers who placed an order amount greater than the average order amount.
SELECT CUST_CODE, ORD_AMOUNT  FROM ORDERS
WHERE ORD_AMOUNT > (SELECT AVG(ORD_AMOUNT) FROM ORDERS)
ORDER BY ORD_AMOUNT DESC 

-- Find agents who handle customers from the same city as the agent’s working area.
SELECT AGENT_NAME, WORKING_AREA FROM AGENTS
WHERE WORKING_AREA IN (SELECT CUST_CITY FROM CUSTOMER)

-- Find all orders whose amount is greater than the maximum advance amount.
SELECT MAX(ADVANCE_AMOUNT) FROM ORDERS

SELECT ORD_NUM, ORD_AMOUNT FROM ORDERS
WHERE ORD_AMOUNT > (SELECT MAX(ADVANCE_AMOUNT) FROM ORDERS)
ORDER BY ORD_AMOUNT DESC


-- Find customers who made the highest order.


-- Find customers who placed an order through a specific agent (e.g., A001).
SELECT CUST_NAME FROM CUSTOMER
WHERE CUST_CODE IN (SELECT CUST_CODE FROM ORDERS WHERE AGENT_CODE = 'A001')


-- Find agents who earn commission above the average commission.


-- Find customers who have not placed any orders.
SELECT CUST_NAME FROM CUSTOMER
WHERE CUST_CODE NOT IN (SELECT CUST_CODE FROM ORDERS)



-- 1. Find customers whose order amount is greater than the average order amount of their agent
SELECT CUST_NAME, ORDERS.ORD_AMOUNT FROM CUSTOMER
LEFT JOIN ORDERS ON CUSTOMER.CUST_CODE = ORDERS.CUST_CODE
WHERE ORDERS.ORD_AMOUNT > (
    SELECT AVG(ORD_AMOUNT) FROM ORDERS
    LEFT JOIN AGENTS ON ORDERS.AGENT_CODE = AGENTS.AGENT_CODE
)
ORDER BY ORD_AMOUNT 

-- STEP ONE FIND THE ORDER AMOUNT OF CUSTOMERS
SELECT CUST_NAME, ORDERS.ORD_AMOUNT FROM CUSTOMER
LEFT JOIN ORDERS ON CUSTOMER.CUST_CODE = ORDERS.CUST_CODE


-- STEP TWO FIND THE AVERAGE ORDER AMOUNT OF AGENTS
SELECT AVG(ORD_AMOUNT) FROM ORDERS
LEFT JOIN AGENTS ON ORDERS.AGENT_CODE = AGENTS.AGENT_CODE
    


-- 2. Find agents who handle more customers than the average number of customers handled by agents.



-- 3. Find customers who placed an order amount greater than the average order amount of all customers in their city.

-- Find customers who placed an order amount
SELECT CUST_NAME, CUST_CITY, ORDERS.ORD_AMOUNT FROM CUSTOMER
LEFT JOIN ORDERS ON ORDERS.CUST_CODE = CUSTOMER.CUST_CODE
WHERE ORD_AMOUNT > (
    -- the average order amount of all customers in their city.
    SELECT AVG(ORD_AMOUNT) FROM ORDERS
    LEFT JOIN CUSTOMER ON CUSTOMER.CUST_CODE = ORDERS.CUST_CODE
)
ORDER BY ORD_AMOUNT DESC;

