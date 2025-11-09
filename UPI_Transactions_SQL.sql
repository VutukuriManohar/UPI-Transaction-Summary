create database upitransactions;

use upitransactions;

show tables;

select * from upi;


-- Q1 Find total number of transactions

select count(*) as total_transactions from upi;

-- Q2 Find total successful transactions

select count(*) as total_approved_transactions 
from upi
where status = 'Success';

-- Q3 Find total failed transactions

select count(*) as total_approved_transactions 
from upi
where status = 'Failed';

-- Q4 Calculate total transaction amount

select sum(Amount) as Total_amount
from upi;

-- Q5 Find average transaction amount

select avg(Amount) as Average_amount
from upi;

-- Q6 Count transactions by TransactionType (Payment vs Transfer)

select TransactionType,count(*) as Transaction_count
from upi
group by TransactionType
order by Transaction_count desc;

-- Q7 Show total amount sent by each BankNameSent

select BankNameSent,sum(Amount) as Total_amount
from upi
group by BankNameSent
order by Total_amount desc;

-- Q8 Count transactions by city

select City,count(*) as total_transactions
from upi
group by city
order by total_transactions desc;

-- Q9 Find highest transaction amount

select * from upi
order by Amount desc
limit 1;

-- Q10 Find lowest transaction amount

select * from upi
order by Amount
limit 1;

-- Q11 Find total amount for each merchant

select MerchantName, sum(Amount) as total_amount
from upi
group by MerchantName
order by total_amount desc;

-- Q12 Find total successful and failed transactions grouped by PaymentMethod

select PaymentMethod,
	sum(case when status = 'Success' then 1 else 0 end)as successcount,
    sum(case when status = 'Failed' then 1 else 0 end)as Failedcount
from upi
group by PaymentMethod;

-- Q13 Find total transactions per Gender

select gender,count(*) as total_transactions
from upi
group by gender;

-- Q14 Get average age of customers

select avg(CustomerAge) from upi;

-- Q15 List all failed transactions with merchant and amount

select transactionid, MerchantName, Amount
from upi
where status = 'Failed';

-- Q16 Find the number of transactions done on each date.

select transactiondate, count(*) as totaltransactions
from upi
group by transactiondate
order by transactiondate;

-- Q17 Get the total amount of transactions for each currency.

select currency, count(*) as total_transactions
from upi
group by currency
order by total_transactions desc;

-- Q18 Show the top 3 highest transaction amounts with their merchant and city.

select MerchantName, city, amount
from upi
order by amount desc
limit 3;

-- Q19 Count transactions per PaymentMode (Instant / Scheduled).

select PaymentMode, count(*) as transactions_count
from upi
group by PaymentMode
order by transactions_count desc;

-- Q20 Find total transactions completed on Mobile device.

select count(*) as total_transactions_on_mobile
from upi
where DeviceType = 'mobile';

-- Q21 Get average amount grouped by PaymentMethod.

select PaymentMethod, avg(amount) as average_amount
from upi
group by PaymentMethod;

-- Q22 List merchants with total amount greater than 1500.

select MerchantName, sum(amount) as total_amount
from upi
group by MerchantName
having sum(amount)>1500;

-- Q23 Find all transactions where RemainingBalance is less than 2000

select *
from upi
where RemainingBalance < 2000;

-- Q24 Count transactions grouped by City and Gender.

select city, gender, count(*) as txscount
from upi
group by city, gender
order by txscount desc;

-- Q25 Show average age for each purpose.

select purpose, avg(CustomerAge)
from upi
group by purpose;