/* 1.What are the top-paying data analyst jobs ?
- identifly the top 10 highest--paying Data Analyst role that are available remotely.
- Focuses on job posting with soecified salaries(remove nulls).
- Why? Highlight the top-paying opprtunities for Data Analysts, offering insights into employee.
*/

SELECT
    job_id,
    job_title,
    cd.name AS company_name,
    job_location,
    job_schedule_type,
    salary_year_avg,
    job_posted_date
FROM
    job_postings_fact
LEFT JOIN company_dim AS cd ON job_postings_fact.company_id = cd.company_id
WHERE
    job_title_short = 'Data Analyst' AND
    job_location = 'Anywhere' AND
    salary_year_avg IS NOT NULL
ORDER BY 
    salary_year_avg DESC
LIMIT 10;