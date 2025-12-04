CREATE TABLE Student (
	StudentID int NOT NULL,
	StudentName varchar(255) NOT NULL,
	Major varchar(255) NOT NULL
)

INSERT INTO Student(StudentID, StudentName, Major)
VALUES
(1, 'Jack', 'Biology'),
(2, 'Kate', 'Sociology'),
(3, 'Clarie', 'English'),
(4, 'Jack', 'Biology'),
(5, 'Mike', 'Computer Science')

INSERT INTO Student VALUES (6, 'John', 'Chemistry', 3.54)

SELECT * FROM Student

ALTER TABLE Student ADD GPA decimal(3, 2) DEFAULT 0.00
ALTER TABLE Student DROP COLUMN GPA

ALTER TABLE Student ADD Minor varchar(255) DEFAULT 'Undecided'
ALTER TABLE Student DROP COLUMN Minor

UPDATE Student
SET Minor = 'Undecided'
WHERE Minor = NULL

UPDATE Student
SET GPA = 0.00

UPDATE Student
SET Minor = 'Spainish'
WHERE Major = 'English'

DELETE FROM Student
WHERE StudentID = 6

DELETE FROM Student

SELECT * 
FROM Student
WHERE Major = 'Biology' OR Major = 'English'

SELECT *
FROM Student
WHERE Major IN ('Biology', 'English')

DROP TABLE Student
-------------------------------------------------------------------------------------------------------------------------

CREATE TABLE Branch (
	BranchID int NOT NULL PRIMARY KEY,
	BranchName varchar(20) NOT NULL,
	ManagerID int,
	ManagerStartDate date NOT NULL
)

CREATE TABLE Employee (
	EmployeeID int NOT NULL PRIMARY KEY,
	FirstName varchar(20) NOT NULL,
	LastName varchar(20) NOT NULL,
	DOB date NOT NULL,
	Gender varchar(1) NOT NULL,
	Salary int NOT NULL,
	SupervisorID int,
	BranchID int
)

CREATE TABLE Client (
	ClientID int NOT NULL PRIMARY KEY,
	ClientName varchar(20) NOT NULL,
	BranchID int FOREIGN KEY REFERENCES Branch(BranchID) ON DELETE SET NULL
)

CREATE TABLE WorksWith (
	EmployeeID int FOREIGN KEY REFERENCES Employee(EmployeeID) ON DELETE SET NULL,
	ClientID int FOREIGN KEY REFERENCES Client(ClientID) ON DELETE SET NULL,
	TotalSales int
)

CREATE TABLE BranchSupplier (
	BranchID int FOREIGN KEY REFERENCES Branch(BranchID) ON DELETE SET NULL,
	SupplierName varchar(20) NOT NULL,
	SupplierType varchar(20) NOT NULL
)

DELETE Branch
DELETE Employee
DELETE Client
DELETE WorksWith
DELETE BranchSupplier

INSERT INTO Employee VALUES
(100, 'David', 'Wallance', '1976-11-17', 'M', 250000, NULL, NULL), -- 1
(101, 'Jan', 'Levinson', '1961-05-11', 'F', 110000, 100, NULL), -- 1
(102, 'Micheal', 'Scott', '1964-03-15', 'M', 75000, 100, NULL), -- 2
(103, 'Angela', 'Martin', '1971-06-25', 'F', 63000, 102, NULL), -- 2
(104, 'Kelly', 'Kapoor', '1980-02-05', 'F', 55000, 102, NULL), -- 2
(105, 'Stanley', 'Hudson', '1958-02-19', 'M', 69000, 102, NULL), -- 2
(106, 'Josh', 'Porter', '1969-09-05', 'M', 78000, 100, NULL), -- 3
(107, 'Andy', 'Bernard', '1973-07-22', 'M', 65000, 106, NULL), -- 3 
(108, 'Jim', 'Halpert', '1978-10-01', 'M', 71000, 106, NULL) -- 3

INSERT INTO Branch VALUES
(1, 'Corporate', 100, '2006-02-09'),
(2, 'Scranton', 102, '1992-04-06'),
(3, 'Stamford', 106, '1998-02-13')

INSERT INTO WorksWith VALUES
(105, 400, 55000),
(102, 401, 267000),
(108, 402, 22000),
(107, 403, 5000),
(108, 404, 12000),
(105, 405, 33000),
(107, 406, 26000),
(105, 406, 130000)

INSERT INTO Client VALUES
(400, 'Dunmore Highschool', 2),
(401, 'Lackawana Country', 2),
(402, 'FedEx', 3),
(403, 'Josh Daly Law', 3),
(404, 'Scranton Whitepages', 2),
(405, 'Times Newspaper', 3),
(406, 'FedEx', 2)

INSERT INTO BranchSupplier VALUES
(2, 'Hammer Mill', 'Paper'),
(2, 'Uniball', 'Writing Utensils'),
(3, 'Patriot Paper', 'Paper'),
(2, 'JT Forms & Labels', 'Custom Forms'),
(3, 'Uniball', 'Writing Utensils'),
(3, 'Hammer Mill', 'Paper'),
(3, 'Standford Labels', 'Custom Forms')

SELECT * FROM Branch
SELECT * FROM Employee
SELECT * FROM Client
SELECT * FROM WorksWith
SELECT * FROM BranchSupplier

DROP TABLE Branch
DROP TABLE Employee
DROP TABLE Client
DROP TABLE WorksWith
DROP TABLE BranchSupplier

ALTER TABLE Employee
ADD FOREIGN KEY(BranchID) REFERENCES Branch(BranchID) ON DELETE SET NULL

ALTER TABLE Branch
ADD FOREIGN KEY(ManagerID) REFERENCES Employee(EmployeeID) ON DELETE SET NULL

ALTER TABLE Employee
ADD FOREIGN KEY(SupervisorID) REFERENCES Employee(EmployeeID) ON DELETE SET NULL

ALTER TABLE Branch
DROP COLUMN ManagerID

ALTER TABLE Employee
DROP COLUMN BranchID

ALTER TABLE Employee
ADD SupervisorID int
