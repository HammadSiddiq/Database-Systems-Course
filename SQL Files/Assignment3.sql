SELECT * FROM Audits
SELECT * FROM Customer
SELECT * FROM Transactions
SELECT * FROM Account

DROP TABLE Audits
DROP TABLE Customer
DROP TABLE Transactions
DROP TABLE Account

ALTER TABLE Audits
ADD CONSTRAINT inc IDENTITY(1, 1) (audit_id)

CREATE TRIGGER INSERT_TRIGGER
ON Customer
FOR
	INSERT
AS
BEGIN
	INSERT INTO Audits VALUES (4, NULL, 'Insert Customer', getdate(), 'New Customer Added')
END

INSERT INTO Customer VALUES (4, 'James Vince', 'james@example.com', 123456, '345, High St. Newplace')

CREATE TRIGGER TRANSACTION_INSERT
ON Transactions
FOR
	INSERT
AS
BEGIN
	INSERT INTO Audits VALUES (5, NULL, 'Transaction Insert', getdate(), 'New Transaction Inserted')
END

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