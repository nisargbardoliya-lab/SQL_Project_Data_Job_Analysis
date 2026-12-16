SELECT 
    job_title_short,
    job_location,
    job_via,
    salary_year_avg    
FROM 
    job_postings_fact
WHERE 
    job_location IN ('Boston, MA', 'Anywhere') AND
    (
        (job_title_short = 'Data Analyst' AND salary_year_avg > 100000) OR
        (job_title_short = 'Business Analyst' AND salary_year_avg > 70000)
    );

SELECT
    job_title AS title,
    job_location AS location,
    salary_year_avg AS salary
FROM
    job_postings_fact
WHERE 
    (job_title LIKE '%Data%' OR job_title LIKE '%Business%') AND
    job_title LIKE '%Analyst%' AND
    job_title NOT LIKE '%Senior%';

SELECT
    project_id,
    hours_spent,
    hours_rate AS rate_original,
    SUM(hours_spent * hours_rate) AS project_original_cost,
    hours_rate + 5 AS rate_hike,
    SUM(hours_spent * (hours_rate + 5)) AS project_projected_cost
FROM 
    invoices_fact
GROUP BY 
    project_id;
