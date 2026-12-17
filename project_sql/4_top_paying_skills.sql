/*
    4. What are the top skills based on salary ?
    - Look at the avaerage salary associated with each skill for Data Analyst positions
    - Focuses on toles with specified salaries, regardless of location
    - Why? it reverls how differnt skills impact salary leverls for Data Analysts and 
    helps identifiy the most financially rewarding skill to acquire or imporve
*/

SELECT 
    skills,
    ROUND(AVG(salary_year_avg), 2) AS Average_salary
FROM job_postings_fact
INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id 
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE 
    job_title_short = 'Data Analyst' AND
    salary_year_avg IS NOT NULL AND
    job_work_from_home = TRUE
GROUP BY 
    skills
ORDER BY 
    Average_salary DESC
LIMIT 25

/*
Top Paying Skills – Key Trends
- Big Data & Machine Learning Skills: High salaries are associated with specialized technologies such as PySpark, DataRobot, Pandas, NumPy, and Databricks, highlighting the value of big data processing and machine learning expertise.

- Software Development & Deployment Proficiency: Skills such as Bitbucket, GitLab, Jenkins, Kubernetes, and Airflow indicate strong earning potential for professionals familiar with development workflows, automation, and data pipeline management.

- Cloud & Data Engineering Expertise: Technologies such as GCP, Linux, Elasticsearch, PostgreSQL, and Snowflake-related tools highlight the importance of infrastructure, databases, and scalable data environments in high-paying roles.

[
  {
    "skills": "pyspark",
    "average_salary": "208172.25"
  },
  {
    "skills": "bitbucket",
    "average_salary": "189154.50"
  },
  {
    "skills": "couchbase",
    "average_salary": "160515.00"
  },
  {
    "skills": "watson",
    "average_salary": "160515.00"
  },
  {
    "skills": "datarobot",
    "average_salary": "155485.50"
  },
  {
    "skills": "gitlab",
    "average_salary": "154500.00"
  },
  {
    "skills": "swift",
    "average_salary": "153750.00"
  },
  {
    "skills": "jupyter",
    "average_salary": "152776.50"
  },
  {
    "skills": "pandas",
    "average_salary": "151821.33"
  },
  {
    "skills": "elasticsearch",
    "average_salary": "145000.00"
  },
  {
    "skills": "golang",
    "average_salary": "145000.00"
  },
  {
    "skills": "numpy",
    "average_salary": "143512.50"
  },
  {
    "skills": "databricks",
    "average_salary": "141906.60"
  },
  {
    "skills": "linux",
    "average_salary": "136507.50"
  },
  {
    "skills": "kubernetes",
    "average_salary": "132500.00"
  },
  {
    "skills": "atlassian",
    "average_salary": "131161.80"
  },
  {
    "skills": "twilio",
    "average_salary": "127000.00"
  },
  {
    "skills": "airflow",
    "average_salary": "126103.00"
  },
  {
    "skills": "scikit-learn",
    "average_salary": "125781.25"
  },
  {
    "skills": "jenkins",
    "average_salary": "125436.33"
  },
  {
    "skills": "notion",
    "average_salary": "125000.00"
  },
  {
    "skills": "scala",
    "average_salary": "124903.00"
  },
  {
    "skills": "postgresql",
    "average_salary": "123878.75"
  },
  {
    "skills": "gcp",
    "average_salary": "122500.00"
  },
  {
    "skills": "microstrategy",
    "average_salary": "121619.25"
  }
]

*/
