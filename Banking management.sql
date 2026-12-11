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

insert into Customers values(101,'Rahul','Sharma','rahul@gmail.com','9876543210','1998-04-15');
Select* from Accounts;
insert into Accounts (Account_Id,CustomerID,AccountType,Balance)values(201,101,'Savings',25000);

Set sql_safe_updates =0;

update customers
set phone='9999999999'
where Customers_ID='101';

Select * from customers where Customers_ID='101'; 

update customers
set Email='rahul.sharma@gmail.com' 
where Customers_ID='101';

select * from customers
where Customers_ID='101';

insert into Customers values(102,'Hemant','Kakde','hemant@gmail.com','9876543219','1998-04-16'),
(103,'Harshal','Nimbalkar','harshal@gmail.com','9876543220','1998-04-17'),
(104,'Prashik','Moon','Prashik@gmail.com','9876543221','1998-04-18'),
(105,'Piyush','Mahant','piyush@gmail.com','9876543223','1998-04-19');

select*from accounts;
insert into Accounts (Account_Id,CustomerID,AccountType,Balance)values(202,102,'Savings',26000),
(203,103,'Savings',27000),
(204,104,'Current',28000),
(205,105,'Current',29000);

select* from transactions;
alter table transactions
rename column Account to Amount;
insert into transactions(transaction_Id,TransactiondDate,Amount,TransactionType) value (111,'2026-05-01',10000,'Online'),
(112,'2026-05-02',20000,'Cash'),
(113,'2026-05-03',30000,'Online'),
(114,'2026-05-04',40000,'Cash'),
(115,'2026-05-05',50000,'Online');
select* from branches;
insert into branches values(001,'Pune','Katraj',9182821509),
(002,'Nagpur','Manewada',9182821510),
(003,'Mumbai','Dadar',9182431509),
(004,'Gujrat','jashagdy',9156821509),
(005,'Punjab','Amritsar',9178821509);

select * from loans;
insert into loans values(123,50000,3.2,'2025-04-02','2026-04-03',101),
(124,80000,7.6,'2025-04-06','2026-04-08',102),
(125,10000,5.3,'2025-04-09','2026-04-15',102),
(126,60000,9.5,'2025-04-12','2026-04-26',103),
(127,90000,2.1,'2025-04-23','2026-04-30',105);

update transactions 
set AccountID = Case
when transaction_Id=111  then 201
 when transaction_Id=112  then 202
 when transaction_Id=113  then 204
 when transaction_Id=114  then 203
 when transaction_Id=115  then 201
 end 
 where transaction_Id IN (111,112,113,114,115);
 
 update Accounts 
set Branch_ID = Case
when Account_Id=201  then 001
 when Account_Id=202  then 002
 when Account_Id=203  then 004
 when Account_Id=204  then 003
 when Account_Id=205  then 001
 end 
 where Account_Id IN (201,202,203,204,205);
select * from Accounts;

update accounts
set Balance=30000
where Account_Id =201;

delete from transactions
where transaction_Id=113;

select*from transactions;

DELETE FROM transactions
WHERE AccountID = 202;

delete from accounts
where Account_Id =202;

