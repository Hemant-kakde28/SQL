Show databases;
Create Database BankingDB;
use BankingDB;

Create table Customers
( 
Customers_ID int Primary key,
First_Name varchar(50),
lasr_Name varchar(50),
Email Varchar(100),
phone varchar(15),
AccountCreationDate Date
);

describe customers;
create table accounts(
Account_Id int,
AccountType varchar(50),
Balance Decimal(10,2)
);

Create table Transactions(
transaction_Id Int,
TransactiondDate date,
Account Decimal (10,2),
TransactionType Varchar(20)
);

Create Table Branches(
BranchID int,
BranchName Varchar(50),
BranchAddress Varchar(200),
BranchPhone varchar(15)
);

Create Table AccountBranches (
AssigmentDate Date 
);

Create table Loans(
LoanID int,
LoanAmount Decimal(10,2),
IntrestRate Decimal(10,2),
StartDate Date,
Enddate date
);

Alter table customers
Add DateofBirth date;

Alter table Customers
modify phone varchar(20); 

Alter table accounts
Add constraint chk_MinBalance
check (Balance >=1000);

drop table AccountBranches;

Alter table customers
Add primary key(Customers_ID );

ALTER TABLE Accounts
ADD CustomerID INT;

	
ALTER TABLE Accounts
ADD CustomerID INT;
ALTER TABLE Accounts
ADD CONSTRAINT FK_Accounts_Customers
foreign key (CustomerID)
REFERENCES Customers(Customers_ID);

Alter table customers
modify First_Name varchar(50) Not null; 

Alter Table customers
Add constraint uq_Email unique(Email);   

Alter table Accounts
Add column Branch_ID int;

Alter table Branches
Add constraint primary key(BranchID);

Alter table Accounts 
add constraint FK_Account_Branches
foreign key (Branch_ID) references Branches(BranchID);

Alter table Transactions
Add column AccountID int ;

Alter table Accounts
Add constraint primary key(Account_Id);

Alter table Transactions
Add constraint FK_Account_Transactions 
foreign key (AccountId) references Accounts(Account_Id);

Alter table loans
add column Customer_Id int ;
select * from loans;

Alter table loans 
add constraint foreign key(Customer_Id) references Customers(Customers_ID);

