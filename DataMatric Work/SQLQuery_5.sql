SELECT * FROM CUSTOMER


-- Sub-Queries
-- This is a query inside another query

-- 1 Find all customer whose grade is above the average grade.
SELECT CUST_NAME, GRADE FROM CUSTOMER 
WHERE GRADE > (SELECT AVG(GRADE) FROM CUSTOMER)
ORDER BY GRADE DESC;

-- Find customer who placed an order amount gteater than the average order amount
SELECT CUST_CODE, ORD_AMOUNT FROM ORDERS
WHERE ORD_AMOUNT > (SELECT AVG(ORD_AMOUNT) FROM ORDERS)
ORDER BY ORD_AMOUNT DESC;

-- Find agents who handle customers from the same city as the agent’s working area.
SELECT AGENT_NAME, WORKING_AREA FROM AGENTS
WHERE WORKING_AREA IN (SELECT CUST_CITY FROM CUSTOMER)

-- Find all orders whose amount is greater than the maximum advance amount.
SELECT ORD_NUM, ORD_AMOUNT FROM ORDERS 
WHERE ORD_AMOUNT > (SELECT MAX(ADVANCE_AMOUNT) FROM ORDERS)
ORDER BY ORD_AMOUNT DESC


-- Find customers who made the highest order.
SELECT CUST_NAME, CUST_CITY FROM CUSTOMER
WHERE CUST_CODE = (SELECT CUST_CODE FROM ORDERS WHERE ORD_AMOUNT = (SELECT MAX(ORD_AMOUNT) FROM ORDERS))


-- Find customer who place an order through a specific agent (eg. Agent code A001).
SELECT CUST_NAME, CUST_CITY FROM CUSTOMER
WHERE CUST_CODE = (SELECT CUST_CODE FROM ORDERS WHERE AGENT_CODE = 'A001')

--Find agent who earn commission above the average commission. 
SELECT AGENT_NAME, COMMISSION FROM AGENTS
WHERE COMMISSION > (SELECT AVG(COMMISSION) FROM AGENTS)


-- Find customers who have not placed any orders.
SELECT CUST_NAME, CUST_CITY FROM CUSTOMER
WHERE CUST_CODE NOT IN (SELECT CUST_CODE FROM ORDERS)
ORDER BY CUST_NAME;

--Find customer whose order amount is greater than the average order amount of their agent.
SELECT CUST_NAME, CUST_CITY FROM CUSTOMER
LEFT JOIN ORDERS on CUSTOMER.CUST_CODE = ORDERS.CUST_CODE
WHERE ORD_AMOUNT > (
    SELECT AVG(ORD_AMOUNT) FROM ORDERS 
    LEFT JOIN AGENTS ON ORDERS.AGENT_CODE = AGENTS.AGENT_CODE
   )
 ORDER BY CUST_NAME;

