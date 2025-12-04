SELECT * FROM Audits
SELECT * FROM Customer
SELECT * FROM Transactions
SELECT * FROM Account

DROP TABLE Audits
DROP TABLE Customer
DROP TABLE Transactions
DROP TABLE Account

-----------------------------------------------------------------------------------------------------------------------

----- Start of Setting the Audits Table to Auto Increment -----

ALTER TABLE Audits
DROP COLUMN audit_id;

ALTER TABLE Audits
ADD audit_id INT IDENTITY(1,1);

----- End of Setting the Audits Table to Auto Increment -----

----- Start of Function to Get Customer ID -----

CREATE FUNCTION GetCustomerID ()
RETURNS INT
AS
BEGIN
	RETURN(SELECT Top(1) customer_id FROM Customer ORDER BY customer_id DESC)
END

----- End of Function to Get Customer ID -----

----- Start of Customer Insert Trigger -----

CREATE TRIGGER INSERT_TRIGGER
ON Customer
FOR
	INSERT
AS
BEGIN
	DECLARE @CustomerID int
	CustomerID = GetCustomerID()
	INSERT INTO Audits VALUES (CustomerID, 'Insert Customer', getdate(), 'New Customer Added')
END

----- End of Customer Insert Trigger -----

INSERT INTO Customer VALUES (4, 'James Vince', 'james@example.com', 123456, '345, High St. Newplace')

----- Start of Transaction Insert Trigger -----

CREATE TRIGGER TRANSACTION_INSERT
ON Transactions
FOR
	INSERT
AS
BEGIN
	INSERT INTO Audits VALUES (NULL, 'Transaction Insert', getdate(), 'New Transaction Inserted')
END

----- End of Transaction Insert Trigger -----

CREATE TRIGGER TRANSACTION_DELETE
ON Transactions
FOR
	DELETE
AS
BEGIN
	INSERT INTO Audits VALUES (6, NULL, 'Transaction Delete', getdate(), 'Transaction Deleted')
END

INSERT INTO Transactions VALUES (4, 101, 'deposit', 5000, getdate())

CREATE TRIGGER ACCOUNT_UPDATE
ON Account
FOR
	UPDATE
AS
BEGIN
	INSERT INTO Audits VALUES (6, NULL, 'Account Updation', getdate(), 'An Account has been updated')
END

INSERT INTO Account VALUES (104, 4, 'savings', 10000)

UPDATE Account
SET account_type = 'checking'
WHERE account_id = 104

