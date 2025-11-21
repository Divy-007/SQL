-- Assignment:  pivot data
-- Name: Divy Kushwaha
-- Date: 10-nov-25

/*1. Using your knowledge of how to pivot data, can you list for each year-month that a
     claim is opened, the number of claims that have been opened via each of the channels
	 a customer can use...the website, app, and phone ?

As a minimum you should have 4 columns. If you want to go further, try and work out how 
to put a TOTALS column that sums all claims irrespective of channel used, as the last
column.*/

select * from claims_system.claim
select * from claims_system.handler
select claim_opened,
sum(case when channel_used='PHONE' then 1 else 0 end  ) phone,
sum(case when channel_used='APP' then 1 else 0 end ) app,
sum(case when channel_used='WEBSITE' then 1 else 0 end ) website,
sum (case when channel_used in ('PHONE','APP','WEBSITE') then 1 else 0 end ) total
from claims_system.claim
group by claim_opened
