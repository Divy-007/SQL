-- Assignment:  joins
-- Name: Divy Kushwaha
-- Date: 02-nov-25

/*1. INNER JOIN : List the full name, date of payment and description of payment of all 
     the contacts in the contact table who have had a payment made to them and are not 
	 a business . Ensure you use proper aliasing of tables (and column names if you wish)

to keep your code well readable*/

select concat(c.first_name,'',c.last_name) as full_name , t.cheq_date as date_of_payment ,
cheq_description 
from claims_system.contact c
inner join claims_system.transaction t
on t.cheq_payee=c.id
WHERE c.last_name != 'n/a';

/*2. LEFT JOIN : Extend the query for (1) by including all contacts whether they've 
     had cheques issued to them or not.*/


select concat(c.first_name,'',c.last_name) as full_name , t.cheq_date as date_of_payment ,
cheq_description 
from claims_system.contact c
left join claims_system.transaction t
on t.cheq_payee=c.id
WHERE c.last_name != 'n/a';
	 

/*3.  OUTER JOIN : display the first and last name of all contacts and their address line.
       Display all contacts

and all addresses whether or not they have a corresponding record in the other table

*/

select c.first_name ,c.last_name, a.address from claims_system.contact c
full join claims_system.address a
on a.id=c.address_id

