-- SUBQUERIES

--1. when single row and single column
select * from claims_system.transaction 
where cheq_amount>
(select avg(cheq_amount) from claims_system.transaction);


--2. when multiple row and single/multiple column


select * from claims_system.contact
where 
address_id in (select id from claims_system.address where city='Wick');

-- 3. corelated subquery 

select cheq_payee ,cheq_amount from claims_system.transaction myouterquery
where cheq_amount >
(select avg(cheq_amount) from claims_system.transaction where cheq_payee=myouterquery.cheq_payee);


select * from claims_system.transaction


--other use of subquery 
--> using 'from'
select first_name,last_name from 
(select * from claims_system.contact where address_id=417)

--> using subquery in the form of column
select cheq_amount , (select max(cheq_amount) from claims_system.transaction) lasrgest_cheq_eritten
from claims_system.transaction;

--> using subquery in the form 'with'
with 
largest_cheq as
(select max(cheq_amount) as maxcheq from claims_system.transaction),
smallest_cheq as 
(select min(cheq_amount) as smallcheq from claims_system.transaction)

select * from largest_cheq,smallest_cheq;

