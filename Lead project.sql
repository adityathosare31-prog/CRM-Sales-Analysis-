use leadproject;

SELECT COUNT(*) AS total_leads
FROM leads;

/*Converted leads*/

SELECT COUNT(*) AS converted_leads
FROM leads
WHERE status = 'Converted';

/*conversion rate*/

SELECT 
    (COUNT(CASE WHEN status = 'Converted' THEN 1 END) * 100.0) 
    / COUNT(*) AS conversion_rate
FROM leads;

/* converted accounts*/

SELECT COUNT(*) AS converted_accounts
FROM leads
WHERE status = 'Converted';

/* converted opportunities*/
SELECT COUNT(*) AS converted_opportunities
FROM leads
WHERE status = 'Converted';

/* Lead by industry*/
SELECT 
    industry,
    COUNT(*) AS total_leads
FROM leads
GROUP BY industry
ORDER BY total_leads DESC;

/* lead by source*/
SELECT `Lead Source`, COUNT(*) AS total_leads
FROM leads
GROUP BY `Lead Source`;

/*converted vs non converted*/
SELECT 
    COUNT(CASE WHEN status = 'Converted' THEN 1 END) AS converted_leads,
    COUNT(CASE WHEN status <> 'Converted' THEN 1 END) AS not_converted_leads
FROM leads;

/* Average Lead Score by Status*/
SELECT 
    status,
    AVG(`Pardot Score`) AS avg_score
FROM leads
GROUP BY status;

/* Lead Distribution (Dense Ranking)*/
SELECT 
    industry,
    COUNT(*) AS total_leads,
    RANK() OVER (ORDER BY COUNT(*) DESC) AS rank_position
FROM leads
GROUP BY industry;