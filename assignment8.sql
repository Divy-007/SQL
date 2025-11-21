-- Assignment:  column data manipulation
-- Name: Divy Kushwaha
-- Date: 10-nov-25

/*1. Find the first word in every contact name that we have that is a commercial/business
     contact. In the same statement select the full company name along side it. hint, 
	 if you're reading up to the first space, remember that not all company names will 
	 have multiple words in their business name so you may need to add a space to ensure
	 there is one.*/

SELECT 
SUBSTRING(c.first_name FROM 1 FOR POSITION (' ' IN c.first_name||' ') ), 
c.first_name
FROM claims_system.contact c
WHERE c.contact_type = 'COMMERCIAL'


/*2. Show how you would ensure that you remove the space at the end of a string you
     bring back. Perhaps you found this in your solution to Q1.*/
	 
SELECT 
RTRIM (SUBSTRING(c.first_name FROM 1 FOR POSITION (' ' IN c.first_name||' ') )
), c.first_name
FROM claims_system.contact c
WHERE c.contact_type = 'COMMERCIAL'

/*3. Print the full name of all the claims handlers in UPPERCASE. Only use the UPPER
    function once.*/

select upper(concat(first_name  ||' ' ||  last_name )) as claim_handler_name
from claims_system.handler

/*4.  Show the average cheque value for the payments made in the transaction table
     rounded up to the nearest pound sterling.*/
SELECT CEIL(AVG(cheq_amount)) FROM claims_system.transaction

/*5.  List each transaction description and the YEAR-MONTH of the associated transaction.
      Bonus, group the results to find which YEAR-MONTH had the most payments to body 
	  shops.*/
SELECT cheq_description, TO_CHAR(cheq_date, 'YYYY/MM') AS year_month
from claims_system.transaction  

SELECT cheq_description, TO_CHAR(cheq_date, 'YYYY/MM') AS year_month , count(*)
from claims_system.transaction  
group by cheq_description,year_month
having cheq_description='body shop'
order by cheq_description,year_month

/*6. When you look at the dates associated with transactions for claims, can you analyse
    the date that a claim is closed and compare it with the last cheque that was issued
	for that claim? Are there any anomalies or strange results that stand out? [One of 
	the key skills in data analysis is to discover anomalies in data that don't match 
	the reality of real world events. These may be caused by operation application issues
	or in this case, an instructor looking to test how good your analysis skills are!]*/


SELECT id, last_cheq_date - claim_closed AS the_diff 
FROM
(
  SELECT c.id, c.claim_closed, max(t.cheq_date) last_cheq_date FROM claims_system.claim c
  JOIN claims_system.financial_exposure f
  ON f.claim_id = c.id
  JOIN claims_system.transaction t
  ON t.financial_exposure_id = f.id
  WHERE c.claim_closed IS NOT NULL
  GROUP BY 1,2
) my_subquery