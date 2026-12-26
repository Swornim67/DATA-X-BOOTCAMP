-- IN THIS EXTENSIVE CLASS WE ARE USING 2 DIFFERENT TABLES FROM DATAX DATABASE
-- THESE TABLES ARE IMPORTED USING THE CSV FILES 

select * from DataX.customer_details;
select * from DataX.loan_application_matched;
-- =====================================================
-- TYPES OF THE JOINS.
-- =====================================================

-- 1 INNER JOIN			(MOSTLY USED 90% TIMES USED)

-- > MATCHING RECORDS FROM BOTH THE TABLES BUT WITH A CONDITION ON IT.

SELECT * FROM DataX.customer_details as c

JOIN DataX.loan_application_matched  as l 

ON c.customer_id=l.customer_id;				-- THIS IS THE CONDITION IN WHICH WE JOIN THE TABLES.

-- =====================================================
-- TYPES OF ERRORS / VALIDATIONS IN INNER JOIN
-- =====================================================

-- 1. NULL RECORDS
-- Checking whether the joining columns contain NULL values.
-- NULL values do not match each other in a normal INNER JOIN.

-- 2. MISSING RECORDS
-- Checking whether records available in the source table
-- are missing from the target table or vice versa.

-- 3. DUPLICATE RECORDS
-- Checking whether duplicate records exist in either table
-- and whether multiple matches generate duplicate output rows.

-- 4. DATA MISMATCH
-- Checking whether joining column values are different
-- between the source and target tables.

-- 5. INCORRECT JOIN CONDITION
-- Checking whether the correct columns and conditions
-- are used to join the source and target tables.

-- =====================================================
-- SOURCE VS TARGET VALIDATION
-- =====================================================

-- Simply means comparing source data with target data
-- to ensure that data is correctly transferred and loaded.

-- Checking:
-- 1. Record count validation.
-- 2. Column-to-column mapping validation.
-- 3. Source and target data comparison.
-- 4. Missing records validation.
-- 5. Data type validation.
-- 6. Data format validation.
-- 7. NULL value validation.

-- =====================================================
-- DATA QUALITY
-- =====================================================

-- Checking whether the data is accurate, complete,
-- valid, consistent, and unique.

-- Common issues:
-- 1. Random or unwanted data in the table.
-- 2. NULL values.
-- 3. Duplicate records.
-- 4. Invalid data.
-- 5. Incorrect values.

-- =====================================================
-- DATA INCONSISTENCY
-- =====================================================

-- Checking whether the same data has different values
-- or formats across source and target systems.

-- Examples:
-- 1. Male vs M.
-- 2. 2026-12-24 vs 24/12/2026.
-- 3. Different date formats.
-- 4. Different number formats.
-- 5. Different representations of the same information.
-- =====================================================

-- =====================================================
-- INNER JOIN QUESTIONS
-- =====================================================

-- LOAN ID OF THE CUSTOMER,CUSTOMER_NAME,LOAN AMOUNT AND WHETHER THE LOAN WAS APPROVED OR NOT.

select l.application_id,c.customer_name,l.loan_amount_requested,l.loan_status 
from DataX.loan_application_matched l
join DataX.customer_details c
on l.customer_id=c.customer_id;
-- =====================================================
-- =====================================================
-- =====================================================
-- =====================================================

-- 2 LEFT JOIN			(MOSTLY USED 90% TIMES)

-- FORMULA FOR THE LEFT JOIN = INNER JOIN + WHAT EVER IS THERE IN THE LEFT TABLE.

select c.customer_name,l.application_id,l.loan_status,l.loan_amount_requested
from DataX.customer_details c			
left join DataX.loan_application_matched l				
on l.customer_id=c.customer_id;

-- ANTI LEFT JOIN = SIMPLY MEANING ROWS FROM THE LEFT TABLE THAT GOT NO MATCHED IN THE RIGHT TABLE
select c.customer_name,l.application_id,l.loan_status,l.loan_amount_requested
from DataX.customer_details c			
left join DataX.loan_application_matched l				
on c.customer_id=l.customer_id
where l.customer_id is null;					# THIS IS WHAT A ANTI JOIN MEANS.


-- =====================================================
-- =====================================================
-- =====================================================
-- =====================================================

-- 3 RIGHT JOIN			(MOSTLY USED 90% TIMES)

-- FORMULA FOR THE RIGHT JOIN = INNER JOIN + WHAT EVER IS THERE IN THE RIGHT TABLE.

select l.customer_id,c.customer_name,l.application_id,l.loan_status,l.loan_amount_requested
from DataX.customer_details c			
right join DataX.loan_application_matched l				
on l.customer_id=c.customer_id;


-- RIGHT JOIN PERFORMING AS INNER JOIN 
select l.customer_id,c.customer_name,l.application_id,l.loan_status,l.loan_amount_requested
from DataX.customer_details c			
right join DataX.loan_application_matched l				
on l.customer_id=c.customer_id
where c.customer_id is not null;				# just by adding this line of code it simply removes all the null from the left table.


# OPTIMIZATION PART 
select l.customer_id,c.customer_name,l.application_id,l.loan_status,l.loan_amount_requested
from DataX.customer_details c			
right join DataX.loan_application_matched l				
on l.customer_id=c.customer_id
WHERE c.customer_name='Anurag';					# THIS QUERY SIMPLY GETS THE RECORD FIRST THEN ELIMIATES AND SEARCHES FOR THE NAME ANURAG.

select l.customer_id,c.customer_name,l.application_id,l.loan_status,l.loan_amount_requested
from DataX.customer_details c			
Inner join DataX.loan_application_matched l				
on l.customer_id=c.customer_id	AND c.customer_name='Anurag';	# THIS QUERY IS WELL OPTIMIZED BUT RECOMMENED NOT TO USE THIS.


-- =====================================================
-- =====================================================
-- =====================================================
-- =====================================================

-- 4 FULL OUTER JOIN	(NOT SUPPORTED IN THE MYSQL)

-- FORMULA = INNER JOIN + LEFT JOIN + RIGHT JOIN
-- SIMPLY MEANING GIVE ME EVERYTHING A TO Z FROM BOTH THE TABLES.

select * from loan_application_matched l
left join customer_details  c
on c.customer_id=l.customer_id;

# union 				# IT DOESNT INCLUDE BOTH THE TABLES INNER JOIN RECORDS SIMPLY MEANING ONLY KEEPING 1 TABLE INNER JOIN RECORDS.

# union all 			# IT INCLUDES BOTH THE TABLES INNER JOIN RECORDS SIMPLY MEANING BOTH TABLE INNER JOIN RECORDS 2 TIMES.

select * from loan_application_matched l
right join customer_details  c
on c.customer_id=l.customer_id;


#CREATING A VIEW IN THE MYSQL 

create view Full_loan_details as
(
select l.application_id,l.customer_id,l.loan_amount_requested from loan_application_matched l
left join customer_details  c
on c.customer_id=l.customer_id

union 				

select l.application_id,l.customer_id,l.loan_amount_requested from loan_application_matched l
right join customer_details  c
on c.customer_id=l.customer_id
);

# A View in MySQL is a permanently saved SQL query that you can treat just like a regular table.

select * from Full_loan_details;				# IT WORKS LIKE A PERMANENT TABLE IN THE DATABASE.


drop view Full_loan_details;			# THIS IS HOW WE DROP THE VIEW .

-- =====================================================
-- =====================================================
-- =====================================================
-- =====================================================
-- 5 SELF JOIN

-- FORMULA =  JOINING THE SAME TABLE WITH ITSELF 

select a.customer_name as employee,b.customer_name as manager		# JUST RANDOM QUERY TO UNDERSTAND IT.
from customer_details as a 
join customer_details as b
on a.city=b.city and a.customer_id<>b.customer_id;							


-- =====================================================
-- =====================================================
-- =====================================================
-- =====================================================
-- 6 CROSS JOIN 		(NOT USED MUCH)

-- FORMULA = IT SIMPLY PERMUTATION AND COMBINATION OF BOTH THE TABLES RECORDS.

select *
from DataX.customer_details 			
cross join DataX.loan_application_matched ;		

select count(*) from DataX.customer_details;         # TOTAL RECORD IS 50
select count(*) from DataX.loan_application_matched; # TOTAL RECORD IS 50000 

# SO CROSS JOIN SIMPLY DOES THIS 
# 50X50000=2500000   THIS MUCH OF ROW WILL BE GIVEN TO US BY THE CROSS JOIN.




-- =====================================================
-- =====================================================
-- =====================================================
-- =====================================================

#NULL UNDERSTAINDING 

select count(*) from DataX.loan_application_matched;  	-- total is 50000	total match is 125
select count(*) from DataX.customer_details;			-- total is 50

select count(*) from DataX.loan_application_matched l
right JOIN DataX.customer_details c
on c.customer_id=l.customer_id;


# IMPORTANT THING TO KNOW 

#NULL=NULL # THIS IS NOT TRUE IN THE SQL.
