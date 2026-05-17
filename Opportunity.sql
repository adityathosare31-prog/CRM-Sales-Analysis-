use excelr;
select * from opportunity;

#Total Opportunities
SELECT COUNT(`opportunity id`) AS total_opportunities
FROM Opportunity;

#Active Opportunities
SELECT COUNT(`opportunity id`) AS active_opportunities
FROM Opportunity
WHERE stage NOT IN ('Closed Won','Closed Lost');

#Expected Amount
select
	sum(cast(replace(replace(`Expected Amount`,'$',''),',','') As decimal(18,2)))
    as total_amount 
from opportunity;

# Win Rate
SELECT 
	(COUNT(CASE WHEN stage='Closed Won' THEN 1 END) * 100.0) 
	/ COUNT(CASE WHEN stage IN ('Closed Won','Closed Lost') THEN 1 END) 
	AS win_rate
FROM Opportunity;

# Loss Rate
SELECT 
	(COUNT(CASE WHEN stage='Closed Lost' THEN 1 END) * 100.0) 
	/ COUNT(*) AS loss_rate
FROM Opportunity;

# Opportunities by Industries
SELECT
	industry, COUNT(*) AS opportunities
FROM Opportunity
GROUP BY industry
ORDER BY opportunities DESC;
