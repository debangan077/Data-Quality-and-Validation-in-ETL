USE ASSIGNMENT;

## Question 1 : Define Data Quality in the context of ETL pipelines. Why is it more than just data cleaning?

/* Data quality in ETL refers to how accurate, complete, consistent, and reliable the data is throughout the pipeline. 
It’s not just about cleaning data (like removing nulls or fixing errors), but also ensuring the data follows business rules, 
is consistent across sources, and is usable for decision-making. */

## Question 2 : Explain why poor data quality leads to misleading dashboards and incorrect decisions.

/* Poor data quality leads to wrong dashboards because the output is only as good as the input. If data has errors, duplicates, 
or missing values, the analysis becomes misleading. For example, duplicate sales entries can inflate revenue numbers, 
leading managers to take wrong decisions like increasing stock unnecessarily. */

## Question 3 : What is duplicate data? Explain three causes in ETL pipelines.

/* Three common causes in ETL:
1.Multiple data sources – same data coming from different systems.
2.Improper joins – incorrect joins during transformation can repeat records.
3.Reprocessing data – loading the same data again without proper checks.  */

## Question 4 : Differentiate between exact, partial, and fuzzy duplicates

/* Exact duplicates: Completely identical records (same values in all fields).
Partial duplicates: Some fields match, but not all (e.g., same name but different phone number).
Fuzzy duplicates: Slight variations due to typos or formatting (e.g., “DEBANGAN ROY” vs “DEBANGAN R.”).  */

## Question 5 : Why should data validation be performed during transformation rather than after loading?

/* Validation should be done during transformation because fixing errors early saves time and prevents bad data 
from entering the final system. If you validate after loading, you’re already dealing with corrupted data, which is harder and more expensive to fix. */

## Question 6 : Explain how business rules help in validating data accuracy. Give an example.

/* Business rules define what “correct data” actually means. They help check whether the data makes sense in a real-world context.
Example:
If a rule says “Age must be between 0 and 100,” any value outside this range is invalid. This ensures the data is not just clean,
but also logically correct. */

CREATE TABLE Sales_Transaction
(Txn_ID INT,
Customer_ID VARCHAR(10),
Customer_Name VARCHAR(50),
Product_ID VARCHAR(10),
Quantity INT,
Txn_Amount INT,
Txn_Date DATE,
City VARCHAR(50));


INSERT INTO Sales_Transaction 
(Txn_ID, Customer_ID, Customer_Name, Product_ID, Quantity, Txn_Amount, Txn_Date, City)
VALUES
(201, 'C101', 'Rahul Mehta', 'P11', 2, 4000, '2025-12-01', 'Mumbai'),
(202, 'C102', 'Anjali Rao', 'P12', 1, 1500, '2025-12-01', 'Bengaluru'),
(203, 'C101', 'Rahul Mehta', 'P11', 2, 4000, '2025-12-01', 'Mumbai'),
(204, 'C103', 'Suresh Iyer', 'P13', 3, 6000, '2025-12-02', 'Chennai'),
(205, 'C104', 'Neha Singh', 'P14', NULL, 2500, '2025-12-02', 'Delhi'),
(206, 'C105', 'N/A', 'P15', 1, NULL, '2025-12-03', 'Pune'),
(207, 'C106', 'Amit Verma', 'P16', 1, 1800, NULL, 'Pune'),
(208, 'C101', 'Rahul Mehta', 'P11', 2, 4000, '2025-12-01', 'Mumbai');

## Question 7 :  Write an SQL query on Sales_Transactions to list all duplicate keys and their counts using the business key (Customer_ID + Product_ID + Txn_Date + Txn_Amount )

SELECT Customer_ID, Product_ID, Txn_Date, Txn_Amount,
COUNT(*) AS duplicate_count
FROM Sales_Transaction
GROUP BY Customer_ID, Product_ID, Txn_Date, Txn_Amount
HAVING COUNT(*) > 1; 

CREATE TABLE Customers_Master 
(CustomerID VARCHAR(10) PRIMARY KEY,
CustomerName VARCHAR(50),
City VARCHAR(50));

INSERT INTO Customers_Master (CustomerID, CustomerName, City)
VALUES
('C101', 'Rahul Mehta', 'Mumbai'),
('C102', 'Anjali Rao', 'Bengaluru'),
('C103', 'Suresh Iyer', 'Chennai'),
('C104', 'Neha Singh', 'Delhi');

## Question 8 :Identify Sales_Transactions.Customer_ID values that violate referential integrity when joined with Customers_Master and write a query to detect such violations.

SELECT DISTINCT s.Customer_ID
FROM Sales_Transaction s
LEFT JOIN Customers_Master c
ON s.Customer_ID = c.CustomerID
WHERE c.CustomerID IS NULL;


































