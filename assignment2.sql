-- Assignment2: SQL Queries
-- Name: Divy Kushwaha
-- Date: 24-Oct-2025

--Questions for this assignment
/* 1.   Query the contact table and find all the contacts that have a first_name BEGINNING
        with the letter ‘A’. Modify the list to show them in reverse alphabetical order*/

select * from claims_system.contact
where upper(first_name) like 'A%' order by first_name desc ;


/*2.  Extend the SELECT statement in Q1 to include all contacts that have a first_name
      beginning with the letter ‘A’ and a last_name beginning with a letter ’C’.*/

select * from claims_system.contact
where upper(first_name) like 'A%' and upper(last_name) like 'C%' order by first_name desc;

/*3.   Query the contact table and find all the contacts that have a first_name BEGINNING
       with the letter ‘A‘ or ‘B’*/

select * from claims_system.contact
where upper(first_name) like 'A%' or upper(first_name) like 'B%' order by first_name asc



/*4. Can you find the first and last name of all the drivers in all the claims ?
    hint: use EXISTS*/

select first_name,last_name from claims_system.contact c1
where exists 
(
 select * from claims_system.claim_event c2
 where  c2.driver=c1.id
)

/*5. Query the address table and find a list of addresses where the cities are Cheltenham,
     Sherborne or Hertford. Display only the address, city and postcode.*/

select address,city,postcode from claims_system.address
where upper(city) in ('CHELTENHAM','SHERBORNE','HERTFORD');

/* 6. Find all the cheques from the claim table where the claim was opened in the date 
      range 1st January 2022 to 31st January 2022. Note a date is represented in single
	  quotes like this: '1999-01-01' for 1st Jan 1999.*/

select * from claims_system.claim 
where claim_opened between '2022-01-01' and '2022-01-31';
