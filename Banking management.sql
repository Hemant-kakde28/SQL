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