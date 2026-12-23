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

Select * from Customers ;

select First_Name , Lasr_Name ,Email, phone from Customers;

select Account_Id,AccountType ,Balance from Accounts;

Select * from Accounts where AccountType= "Savings";

Select * from Accounts where balance>25000;

select* from transactions where amount between 5000 And 20000; 

select* from Customers;

select First_Name,Lasr_Name,Email,phone
from customers; 

select Account_Id,AccountType,Balance from Accounts;

select*from Accounts 
where AccountType ="Savings";

select*from Accounts 
where Balance >25000;

select*from Transactions 
where Amount between 5000 and 20000;

SELECT * FROM Customers
WHERE Customers_ID IN (101,102,103);

SELECT * FROM Customers
WHERE First_Name LIKE 'R%';

Select * from Accounts
where Accounttype ="Current"; 

Select * from Accounts
where Balance <15000 ; 

Select * from Transactions
where Amount between 1000 and 10000 ; 

SELECT * FROM Customers
WHERE Customers_ID IN (104,105);

SELECT * FROM Customers
WHERE Lasr_Name like 'S%';

SELECT * FROM Customers
ORDER BY First_Name ASC;

SELECT * FROM Accounts
ORDER BY Balance DESC;

SELECT DISTINCT AccountType
FROM Accounts;

SELECT * FROM Accounts
ORDER BY Balance DESC
LIMIT 3;

SELECT * FROM Transactions
LIMIT 5 OFFSET 2;

select Last_Name from Customers;

Alter table Customers
Rename column Lasr_Name to Last_Name;

SELECT * FROM Transactions
order by  Amount desc;

select distinct TransactionType from Transactions;

SELECT * FROM Transactions
LIMIT 6 OFFSET 3;

SELECT * FROM Customers
WHERE Phone IS NULL;

SELECT * FROM Customers
WHERE Email IS NOT NULL;

SELECT * FROM Customers
WHERE Email IS NULL;

SELECT * FROM Accounts
WHERE Balance IS NOT NULL;

SELECT Account_ID,
       Balance,
       CASE
           WHEN Balance >= 50000 THEN 'Premium Account'
           WHEN Balance >= 25000 THEN 'Standard Account'
           ELSE 'Basic Account'
       END AS AccountCategory
FROM Accounts;

select*from transactions;

select transaction_Id,Amount ,
	Case 
		when Amount>=45000 then 'High Transactions'
        when Amount>=35000 then 'Medium Transactions'
        else 'Low Transactions'
        End as TransactionCategory
from transactions;

SELECT Account_ID,
       Balance,
       RANK() OVER (ORDER BY Balance DESC) AS BalanceRank
FROM Accounts;

SELECT Transaction_ID,
       Amount,
       SUM(Amount) OVER (ORDER BY TransactiondDate) AS RunningTotal
FROM Transactions;

SELECT Transaction_ID,
       Amount,
       AVG(Amount) OVER () AS AverageTransaction
FROM Transactions;

SELECT CustomerID,
       Balance,
       RANK() OVER (ORDER BY Balance DESC) AS BalanceRank
FROM Accounts;
select * from Accounts;

SELECT Account_ID,
       Balance,
       SUM(Balance) OVER (ORDER BY Balance) AS RunningTotal
FROM Accounts;

select * from Transactions;

select transaction_Id,Amount, 
	Max(Amount) over(order by Amount desc) As Maximum_Amount
from Transactions;

select * from customers
where first_Name like 'A%';

select * from customers 
where Email like '%gmail%';

select * from customers 
where last_Name like '%Kar';

select * from customers 
where First_Name like 'R%';

select * from customers
where email like '%yahoo%';

Select * from customers 
where Last_Name like '%P';

select * from Customers 
where Phone like '%99';

select * from Accounts 
where AccountType in ('Saving','Current');

select * from Transactions
where TransactionType in ('Online','Cash');

select *from Customers 
where Customers_id in(101,102,105);

SELECT *FROM accounts
WHERE AccountType IN ('Salary', 'Savings');

select * from transactions
where TransactionType in('Payment','Deposite');

Select *from Customers 
where Customers_Id in(103,104);

Select * from Accounts
where Account_Id in(201,203);	

Select * from Customers
order by Last_Name Asc;

Select * from Accounts
order by Balance desc;

Select * from transactions
order by transactiondDate desc;

Select * from Customers
order by First_Name Asc;

Select * from Accounts
order by AccountType asc;

Select * from transactions
order by Amount desc;

Select * from Customers
order by DateofBirth desc;

Select * from Accounts
order by Balance desc
limit 5;

select * from Customers
limit 3;

Select * from transactions
limit 5 offset 3;

Select * from transactions 
order by Amount desc
limit 3 ;

select * from Customers
limit 4;

select * from Accounts
limit 3 offset 2;

select * from transactions
limit 5;

select * from Accounts
where AccountType ='Saving'
order by Balance desc;

select * from Customers
where First_Name like'S%'
limit 5;

SELECT * FROM Transactions
WHERE TransactionType IN ('Deposit','Withdrawal')
ORDER BY TransactiondDate DESC;

select* from Customers;

Select First_Name ,upper(First_Name) As Uppercasename  from Customers;

Select last_Name,Lower(First_Name) As Lowercasename from Customers;

Select First_Name,length(First_Name) As NameLength from Customers;

select First_Name ,left(First_Name,3) As initilas from customers;

select First_Name,Last_Name,concat(First_Name," ",Last_Name) As FullName from customers; 

Select Round(1256.75) As rounded_value;

Select Ceil(1256.75) AS Ceiling_Value;

select floor(1256.75) As Floor_Value;

Select abs(-1256) As Abs_Value;

Select Mod(25,4) As Mod_Value;

select * from customers;

SELECT CURDATE(); 

SELECT NOW();

SELECT Customers_ID,
YEAR(DateOfBirth) AS BirthYear
FROM customers;

SELECT Customers_ID,
MONTH(DateOfBirth) AS BirthMonth
FROM customers;

SELECT Customers_ID,
DATEDIFF(CURDATE(),DateOfBirth) AS Days
FROM customers;

SELECT
    First_Name,
    DateOfBirth,
    IF(YEAR(DateOfBirth) <= 1995,
       'Adult',
       'Young') AS Category
FROM Customers;

SELECT
    First_Name,
    IFNULL(Phone, 'Not Available') AS PhoneNumber
FROM Customers;

SELECT GREATEST(
'2000-09-20',
'1995-06-18',
'1997-09-12',
'1993-11-25'
) AS LatestBirthDate;

SELECT LEAST(
'2000-09-20',
'1995-06-18',
'1997-09-12',
'1993-11-25'
) AS EarliestBirthDate;

SELECT
    First_Name,
    NULLIF(First_Name,'Priya') AS Result
FROM Customers;

SELECT SUM(Balance) as total_balance
FROM Accounts;

SELECT AVG(Balance) AS average_balance
FROM Accounts;

SELECT MAX(Balance) AS highest_balance
FROM Accounts;

SELECT MIN(Balance) AS lowest_balance
FROM Accounts;

SELECT COUNT(*) AS total_accounts
FROM Accounts;

SELECT 
    AccountType,
    SUM(Balance) AS TotalBalance
FROM Accounts
GROUP BY AccountType;

SELECT 
    AccountType,
    SUM(Balance) AS TotalBalance
FROM Accounts
GROUP BY AccountType
HAVING SUM(Balance) > 25000;

select* from loans;
Select
    LoanID,
    Customer_ID, LoanAmount, RANK() OVER(
        ORDER BY LoanAmount DESC
    ) AS LoanRank
FROM Loans;

SELECT
    LoanID,
    Customer_ID,
    LoanAmount,
    DENSE_RANK() OVER(
        ORDER BY LoanAmount DESC
    ) AS DenseRank
FROM Loans;

SELECT
    LoanID,
    Customer_ID,
    LoanAmount,
    ROW_NUMBER() OVER(
        ORDER BY LoanAmount DESC
    ) AS RowNumber
FROM Loans;

SELECT
    LoanID,
    Customer_ID,
    LoanAmount,
    ROW_NUMBER() OVER(
        PARTITION BY Customer_ID
        ORDER BY LoanAmount DESC
    ) AS RowNum
FROM Loans;

SELECT
    LoanID, Customer_ID,LoanAmount,
    SUM(LoanAmount) OVER(
        ORDER BY LoanAmount DESC
    ) AS RunningTotal
FROM Loans;

SELECT
    LoanID,
    Customer_ID,
    LoanAmount,
    LAG(LoanAmount) OVER(
        ORDER BY LoanAmount DESC
    ) AS PreviousLoanAmount
FROM Loans;

SELECT
    LoanID, Customer_ID, LoanAmount,
    LEAD(LoanAmount) OVER(
        ORDER BY LoanAmount DESC
    ) AS NextLoanAmount
FROM Loans;

select a.Account_Id,a.AccountType,a.Balance, 
t.transaction_Id,t.TransactiondDate,t.Amount,t.transactionType
from Accounts a
inner join transactions t
on a.account_Id=t.AccountID;

select a.Account_Id,a.AccountType,a.Balance, 
t.transaction_Id,t.TransactiondDate,t.Amount,t.transactionType
from Accounts a
left join transactions t
on a.account_Id=t.AccountID;

select a.Account_Id,a.AccountType,a.Balance,
t.transaction_Id,t.Transactionddate,t.Amount,t.transactiontype
from Accounts a
inner join transactions t
on a.Account_Id=t.AccountID
where t.transactionType='Deposite';

Select a.Account_Id,a.AccountType,a.Balance,
t.transaction_Id,t.Transactionddate,t.Amount,t.transactiontype
from Accounts a
inner join transactions t
where a.Balance>3000
order by a.balance desc;

select avg(Amount) from transactions;

Select * from transactions where amount >(select Avg(Amount) from transactions);

Select Account_Id AccountType,Balance,CustomerID from accounts
where balance >(Select avg(Balance) from Accounts)
order by balance desc;

Select Account_Id,AccountType,Balance,CustomerID from Accounts
where Account_Id in (Select Account_Id from transactions where TransactionType ='Deposit');

select Account_Id,AccountType,Balance,CustomerID from Accounts 
where balance=(select max(balance) from accounts );