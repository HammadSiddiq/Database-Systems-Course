SELECT * FROM Audits
SELECT * FROM Customer
SELECT * FROM Transactions
SELECT * FROM Account

DELETE Audits
DELETE FROM Customer WHERE customer_id = 4
DELETE FROM Account WHERE account_id = 44
DELETE Transactions


DROP TABLE Audits
DROP TABLE Customer
DROP TABLE Transactions
DROP TABLE Account

CREATE TABLE Audits (
	audit_id INT IDENTITY(1,1) PRIMARY KEY,
	user_id int,
	action varchar(255),
	timestamp datetime,
	details varchar(255)
)


DROP TRIGGER INSERT_TRIGGER
DROP TRIGGER TRANSACTION_INSERT
DROP TRIGGER TRANSACTION_DELETE
DROP TRIGGER ACCOUNT_UPDATE
-----------------------------------------------------------------------------------------------------------------------

----- Start of Setting the Audits Table to Auto Increment -----

ALTER TABLE Audits
DROP COLUMN audit_id;

ALTER TABLE Audits
ADD audit_id INT IDENTITY(1,1);

----- End of Setting the Audits Table to Auto Increment -----

----- Start of Function to Get Customer ID -----

CREATE FUNCTION GetCustomerID()
RETURNS INT
AS
BEGIN
	RETURN(SELECT Top(1) customer_id FROM Customer ORDER BY customer_id DESC)
END

----- End of Function to Get Customer ID -----

----- Start of Function to Get Account ID -----

CREATE FUNCTION GetAccountID()
RETURNS INT
AS
BEGIN
	RETURN(SELECT Top(1) account_id FROM Transactions ORDER BY account_id DESC)
END

----- End of Function to Get Account ID -----

----- Start of Customer Insert Trigger -----

CREATE TRIGGER INSERT_TRIGGER
ON Customer
FOR
	INSERT
AS
BEGIN
	DECLARE @CustomerID int
	SET @CustomerID = dbo.GetCustomerID()
	INSERT INTO Audits VALUES (08, 'Insert Customer', getdate(), 'New Customer Added')
END
----- End of Customer Insert Trigger -----

----- Start of Transaction Insert Trigger -----

CREATE TRIGGER TRANSACTION_INSERT
ON Transactions
FOR
	INSERT
AS
BEGIN
	DECLARE @AccountID int
	SET @AccountID = dbo.GetAccountID()
	INSERT INTO Audits VALUES (08, 'Transaction Insert', getdate(), 'New Transaction Inserted')
END

----- End of Transaction Insert Trigger -----

----- Start of Transaction Delete Trigger -----

CREATE TRIGGER TRANSACTION_DELETE
ON Transactions
FOR
	DELETE
AS
BEGIN
	DECLARE @AccountID int
	SET @AccountID = dbo.GetAccountID()
	INSERT INTO Audits VALUES (08, 'Transaction Delete', getdate(), 'Transaction Deleted')
END

----- End of Transaction Delete Trigger -----

----- Start of Account Update Trigger -----

CREATE TRIGGER ACCOUNT_UPDATE
ON Account
FOR
	UPDATE
AS
BEGIN
	DECLARE @CustomerID int
	SET @CustomerID = dbo.GetCustomerID()
	INSERT INTO Audits VALUES (08, 'Account Updation', getdate(), 'An Account has been updated')
END

----- End of Account Update Trigger -----

----- Start of Creating a Customer & His Account -----

INSERT INTO Customer VALUES (4, 'Hammad Siddique', 'hammad@example.com', 435677, '999, Downing St. Othersite')
INSERT INTO Account VALUES (44, 4, 'checking', 3000)

DELETE FROM Customer WHERE customer_id = 4
DELETE FROM Account	WHERE account_id = 44

----- End of Creating a Customer & His Account -----


----- Start of 4 Transactions -----

INSERT INTO Transactions VALUES (4, 44, 'deposit', 2000, getdate())
UPDATE Account
SET balance = balance + 2000
WHERE account_id = 101

INSERT INTO Transactions VALUES (5, 44, 'withdrawal', 500, getdate())
UPDATE Account
SET balance = balance - 500
WHERE account_id = 102

INSERT INTO Transactions VALUES (6, 44, 'deposit', 4000, getdate())
UPDATE Account
SET balance = balance + 4000
WHERE account_id = 103

INSERT INTO Transactions VALUES (7, 44, 'withdrawal', 1000, getdate())
UPDATE Account
SET balance = balance - 1000
WHERE account_id = 104

----- End of 4 Transactions -----

----- Start of Checking All Transactions -----

SELECT c.name, a.account_id, a.account_type, t.transaction_type, t.amount, t.timestamp
FROM Customer c
JOIN Account a ON c.customer_id = a.customer_id
JOIN Transactions t ON a.account_id = t.account_id
WHERE c.name = 'Hammad Siddique'

----- End of Checking All Transactions -----