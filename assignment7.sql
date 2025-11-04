-- Assignment:  order by
-- Name: Divy Kushwaha
-- Date: 04-nov-25

/*1.  We looked at just a few aggregate functions in the lesson. There are many. To work out
      the total sum of multiple column values we use the SUM() function. Can you use work
	  out how to use this function to calculate the total cost to the company of all 
	  payments found in the transaction table?*/
select sum(cheq_amount) as total_payment
from claims_system.transaction 


/*2.  Work out the average cost of a cheque paid for each payee. Indicate whether it is a
      business. ORDER the output, such that businesses are shown last.

Hint: we are using multiple techniques here including GROUP BY and CASE.*/

select * from claims_system.transaction

SELECT c.first_name, c.last_name,
CASE WHEN c.last_name != 'n/a' THEN c.last_name ELSE 'Business' END contact_type,
ROUND(AVG(cheq_amount),2) avg_cheq
FROM claims_system.transaction t
JOIN claims_system.contact c
ON t.cheq_payee = c.id
GROUP BY c.first_name, c.last_name
ORDER BY c.last_name


/*3.  Adjust the query for (2) to show only those where the average payment is more than
      £1000*/

SELECT c.first_name, c.last_name,
CASE WHEN c.last_name != 'n/a' THEN c.last_name ELSE 'Business' END contact_type,
ROUND(AVG(cheq_amount),2) avg_cheq
FROM claims_system.transaction t
JOIN claims_system.contact c
ON t.cheq_payee = c.id
GROUP BY c.first_name, c.last_name
HAVING AVG(cheq_amount) > 1000