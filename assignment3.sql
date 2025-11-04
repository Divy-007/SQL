-- Assignment: comparison operators
-- Name: Divy Kushwaha
-- Date: 24-Oct-2025

/* 1.  Find all the cheques paid from the TRANSACTION table where the amount is greater than 
       £5000*/

select * from claims_system.transaction where cheq_amount>5000.00;

/*2.  Find all the claims where the claim was opened after 1st Jan 2022.  */

select * from claims_system.transaction where cheq_date>'2022-01-01';

/*3.  Find all the claims where the claim was opened after 1st Jan 2022 and closed
      before or on 1st March 2022 */

 select * from claims_system.transaction where  cheq_date>'2022-01-01' and cheq_date<'2022-03-01';


/* 4.  List all the claim records where the claim was closed on 26th January 2022 */

 select * from claims_system.transaction where  cheq_date='2022-01-26' ;
