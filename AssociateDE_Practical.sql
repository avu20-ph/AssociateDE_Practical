--Task 1
SELECT client_id,
TO_DATE(TO_CHAR(date_of_birth::timestamp, 'YYYY-MM-DD'), 'YYYY-MM-DD') AS date_of_birth,
CASE WHEN LOWER(TRIM(employment_status)) = 'unemployed' THEN 'unemployed'
ELSE 'employed'
END AS employment_status,
UPPER(country) AS country
FROM public.client

--Task 2
SELECT repayment_id, loan_id, repayment_date, repayment_amount,
CASE WHEN (repayment_channel IS NULL OR repayment_channel = '-') AND repayment_amount > 4000 THEN 'bank account'
WHEN (repayment_channel IS NULL OR repayment_channel = '-') AND repayment_amount < 1000 THEN 'mail'
ELSE repayment_channel END AS repayment_channel
FROM repayment;

--Task 3
SELECT l.client_id, c2.contract_date, l.principal_amount, l.loan_type
FROM public.loan AS l
JOIN public.client AS c ON c.client_id = l.client_id
JOIN public.contract AS c2 ON c2.contract_id = l.contract_id 
WHERE c2.contract_date >= '2022-01-01'
AND c.country = 'USA'

--Task 4
SELECT l.loan_type, c.country, AVG(l.interest_rate) as avg_rate
FROM loan AS l
JOIN client AS c ON l.client_id=c.client_id
GROUP BY l.loan_type, c.country
