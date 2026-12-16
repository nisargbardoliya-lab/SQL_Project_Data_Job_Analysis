SELECT 
    company_id,
    name As Company_name
FROM 
    company_dim
WHERE company_id IN(
SELECT 
    company_id
FROM
    job_postings_fact
WHERE 
    job_no_degree_mention = true
ORDER BY 
    company_id 

)


WITH company_job_count AS (
    SELECT
        company_id,
        COUNT(*) AS Total_jobs
    FROM
        job_postings_fact
    GROUP BY
        company_id
)

SELECT 
    company_dim.name AS company_name,
    company_job_count.Total_jobs
FROM 
    company_dim
LEFT JOIN company_job_count 
    ON company_job_count.company_id = company_dim.company_id
ORDER BY
    Total_jobs DESC;

with remote_job_skills AS (
SELECT 
    skill_id,
    COUNT(*) AS skill_count
FROM
    skills_job_dim AS skill_to_job
INNER join job_postings_fact AS job_posting ON job_posting.job_id = skill_to_job.job_id
WHERE
    job_posting.job_work_from_home = true AND
    job_posting.job_title_short = 'Data Analyst'
GROUP BY
    skill_id
)

SELECT  
    skill.skill_id,
    skills AS skill_name,
    skill_count

FROM remote_job_skills
INNER JOIN skills_dim AS skill ON skill.skill_id = remote_job_skills.skill_id
ORDER BY
    skill_count DESC
LIMIT 5