create database crm_project;
use crm_project;
Describe leads;
SELECT COUNT(*) FROM leads;
SELECT COUNT(*) FROM opportunity ;

#1) total leads#
SELECT COUNT(*) AS total_leads
FROM leads;
#2) converted leads
SELECT COUNT(*) AS converted_leads
FROM leads
WHERE `Converted` = 'true';

#3) conversion rate 
SELECT 
    ROUND(
        COUNT(CASE WHEN `Converted` = 'true' THEN 1 END) * 100.0 
        / COUNT(*),
    2) AS conversion_rate
FROM leads;

#4) converted accounts
SELECT 
    ROUND(
        COUNT(CASE WHEN `Converted` = 'true' THEN 1 END) * 100.0 
        / COUNT(*),
    2) AS conversion_rate
FROM leads;
#5) average revenue per customer 
SELECT 
    SUM(`Amount`) / 699 AS revenue_per_account
FROM opportunity;

#6) lead by  source 
SELECT 
    `Lead Source`,
    COUNT(*) AS total_leads
FROM leads
GROUP BY `Lead Source`
ORDER BY total_leads DESC;

#7) Conversion Rate by Source
SELECT 
    `Lead Source`,
    COUNT(*) AS total_leads,
    COUNT(CASE WHEN `Converted` = 'true' THEN 1 END) AS converted,
    ROUND(
        COUNT(CASE WHEN `Converted` = 'true' THEN 1 END) * 100.0 / COUNT(*),
    2) AS conversion_rate
FROM leads
GROUP BY `Lead Source`;

#8) lead by stages 
SELECT 
    Status,
    COUNT(*) AS total_leads
FROM leads
GROUP BY Status;

#9)  lead by industry 
SELECT 
    Industry,
    COUNT(*) AS total_leads
FROM leads
GROUP BY Industry;

#  opportunity   
#1) total opp
SELECT COUNT(*) FROM opportunity;

#2) Expected Revenue 
SELECT 
    ROUND(SUM(`Expected Amount`),2) AS expected_revenue
FROM opportunity;

#3) weighted revenue  
SELECT 
    ROUND(
        SUM(`Expected Amount` * (`Probability (%)` / 100.0)),
    2) AS weighted_revenue
FROM opportunity;

#4) pipline confidence 
SELECT 
    ROUND(
        SUM(`Expected Amount` * (`Probability (%)` / 100.0)) 
        / SUM(`Expected Amount`) * 100,
    2) AS pipeline_confidence
FROM opportunity;

# 4) win rate 
SELECT 
    ROUND(
        COUNT(CASE WHEN Stage = 'Closed Won' THEN 1 END) * 100.0 /
        COUNT(CASE WHEN Stage IN ('Closed Won','Closed Lost') THEN 1 END),
    2) AS win_rate
FROM opportunity;

#5) loss rate 
SELECT 
    ROUND(
        COUNT(CASE WHEN Stage = 'Closed Lost' THEN 1 END) * 100.0 /
        COUNT(CASE WHEN Stage IN ('Closed Won','Closed Lost') THEN 1 END),
    2) AS loss_rate
    FROM opportunity;
    
    # 6) open piple line 
    SELECT 
    ROUND(
        COUNT(CASE 
            WHEN Stage NOT IN ('Closed Won','Closed Lost') THEN 1 
        END) * 100.0 / COUNT(*),
    2) AS open_pipeline_percent
FROM opportunity;

#7) total  won  
SELECT 
    ROUND(SUM(`Amount`),2) AS total_won_revenue
FROM opportunity
WHERE Stage = 'Closed Won';

#8) average deal size won 
SELECT 
    ROUND(AVG(`Amount`),2) AS avg_deal_size
FROM opportunity
WHERE Stage = 'Closed Won';

#9) revenue by stages open 
SELECT 
    Stage,
    ROUND(SUM(`Expected Amount`),2) AS revenue
FROM opportunity
WHERE Stage NOT IN ('Closed Won','Closed Lost')
GROUP BY Stage;

#10 opportunity by  stage 
SELECT 
    Stage,
    COUNT(*) AS opportunity_count
FROM opportunity
GROUP BY Stage;

# win loss by industry 
SELECT 
    COALESCE(NULLIF(Industry,''),'Unknown') AS Industry,
    COUNT(CASE WHEN Stage = 'Closed Won' THEN 1 END) AS won,
    COUNT(CASE WHEN Stage = 'Closed Lost' THEN 1 END) AS lost
FROM opportunity
GROUP BY Industry;

SELECT 
    COALESCE(NULLIF(Industry,''),'Unknown') AS Industry,
    COUNT(CASE WHEN Stage = 'Closed Won' THEN 1 END) AS won,
    COUNT(CASE WHEN Stage = 'Closed Lost' THEN 1 END) AS lost,
    ROUND(
        COUNT(CASE WHEN Stage = 'Closed Won' THEN 1 END) * 100.0 /
        COUNT(CASE WHEN Stage IN ('Closed Won','Closed Lost') THEN 1 END),
    2) AS win_rate
FROM opportunity
GROUP BY Industry
ORDER BY win_rate DESC;
