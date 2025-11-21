-- Assignment:  regular expression
-- Name: Divy Kushwaha
-- Date: 10-nov-25

/*1.Find all the contact names where the first_name begins with 'H’ */
select concat(first_name ||''|| last_name ) name from claims_system.contact
where first_name like 'H%'

/*2.  Find all claim records where the loss occurred from 12pm until 1.59pm. Use the
      techniques learnt in this series of lessons to achieve this.*/

select * from claims_system.claim where cast(loss_date as varchar ) 
~* '[1][2-3]:[0-9]+:'

/*3.  Find all the email addresses that fit the format :
      [one character][dot][any number of characters]@.[any number of characters].com*/
	  select email_addr from claims_system.handler
	  where email_addr ~* '^[a-z]\.[a-z 0-9]+@[a-z 0-9]+\.com'

