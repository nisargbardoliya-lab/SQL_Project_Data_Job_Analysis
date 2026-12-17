# Data Analyst Job Market Analysis (SQL)

## 1. Introduction

This project explores the data analytics job market using SQL and PostgreSQL. Built around a relational dataset of real-world job postings, companies, and technical skills, it identifies the highest-paying remote Data Analyst roles, the most in-demand skills, the highest-paying skills, and the optimal skills that balance strong market demand with high compensation.

The main purpose of this project is to turn raw job posting data into clear, actionable career insights for aspiring and practicing Data Analysts while demonstrating practical SQL querying, data modeling, and analytical problem-solving skills.

## 2. Background

Breaking into or advancing within data analytics requires knowing more than just which tools exist—it requires understanding which skills employers actually pay for and ask for most frequently. To answer that question with data rather than guesswork, this project analyzes structured job postings stored in a PostgreSQL database (`sql_course`).

### Objectives

* Load and query a normalized star-schema database of job postings, companies, and required skills.
* Filter specifically for remote **Data Analyst** roles with disclosed annual salaries where applicable.
* Translate SQL query outputs into practical insights on compensation, demand, and skill prioritization.

### Five Main Questions Answered

1. What are the top-paying remote Data Analyst jobs?
2. What skills are required for these top-paying Data Analyst jobs?
3. What are the most in-demand skills for remote Data Analysts?
4. What are the top skills based on average salary?
5. What are the most optimal skills to learn (high demand and high pay)?

## 3. Tools I Used

* **SQL:** Primary query language used for schema creation, data loading, and analytical queries.
* **PostgreSQL:** Relational database management system (localhost:5432, database: `sql_course`) hosting the star-schema tables (`job_postings_fact`, `company_dim`, `skills_dim`, `skills_job_dim`).
* **Visual Studio Code (VS Code):** Code editor used for writing and organizing SQL scripts.
* **SQLTools (VS Code Extension):** Database client configured in `.vscode/settings.json` for connecting to PostgreSQL and running queries.
* **Git & GitHub:** Version control and repository hosting for tracking scripts and sharing the portfolio project.
* **CSV Datasets:** Raw source tables (`company_dim.csv`, `job_postings_fact.csv`, `skills_dim.csv`, `skills_job_dim.csv`) imported via `COPY`.

## 4. The Analysis

### 1. Top-Paying Data Analyst Jobs

**Summary:** This query joins `job_postings_fact` with `company_dim` to retrieve the top 10 remote (`job_location = 'Anywhere'`) Data Analyst positions with non-null `salary_year_avg` values, sorted from highest to lowest. Combined with the results saved in `top_skils.csv` and Query 2, the top-paying remote roles include **Associate Director- Data Insights at AT&T (\$255,829.50)**, **Data Analyst, Marketing at Pinterest Job Advertisements (\$232,423.00)**, **Data Analyst (Hybrid/Remote) at Uclahealthcareers (\$217,000.00)**, **Principal Data Analyst (Remote) at SmartAsset (\$205,000.00)**, **Director, Data Analyst - HYBRID at Inclusively (\$189,309.00)**, **Principal Data Analyst, AV Performance Analysis at Motional (\$189,000.00)**, **Principal Data Analyst at SmartAsset (\$186,000.00)**, and **ERM Data Analyst at Get It Recruit - Information Technology (\$184,000.00)**.

```sql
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
```

### 2. Skills Required for Top-Paying Jobs

**Summary:** Using a Common Table Expression (`top_paying_jobs`) and inner joins with `skills_job_dim` and `skills_dim`, this query maps every skill linked to the top 10 highest-paying roles. Based on the query results recorded in `2_top_paying_job_skills.sql` and `top_skils.csv`, **SQL** leads with a count of **8**, followed closely by **Python** (**7**) and **Tableau** (**6**). Other frequently appearing skills across these high-paying roles include **R**, **Snowflake**, **Pandas**, **Excel**, and **Power BI**, along with cloud and engineering tools such as **Azure**, **AWS**, **Databricks**, and **GitLab**.

```sql
WITH top_paying_jobs AS (
    SELECT
        job_id,
        job_title,
        cd.name AS company_name,
        salary_year_avg
    FROM
        job_postings_fact
    LEFT JOIN company_dim AS cd ON job_postings_fact.company_id = cd.company_id
    WHERE
        job_title_short = 'Data Analyst' AND
        job_location = 'Anywhere' AND
        salary_year_avg IS NOT NULL
    ORDER BY
        salary_year_avg DESC
    LIMIT 10
)
SELECT
    top_paying_jobs.*,
    skills
FROM top_paying_jobs
INNER JOIN skills_job_dim ON top_paying_jobs.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
ORDER BY
    salary_year_avg DESC;
```

### 3. Top In-Demand Skills

**Summary:** This query aggregates job postings by skill using `COUNT(skills_job_dim.job_id)` for all remote Data Analyst postings (`job_work_from_home = TRUE`) and returns the top 5 skills ordered by total demand count. Rather than focusing solely on salary, it highlights the core technical skills that appear most consistently across remote Data Analyst listings.

```sql
SELECT
    skills,
    COUNT(skills_job_dim.job_id) AS demand_count
FROM job_postings_fact
INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE
    job_title_short = 'Data Analyst' AND
    job_work_from_home = TRUE
GROUP BY
    skills
ORDER BY
    demand_count DESC
LIMIT 5;
```

### 4. Top-Paying Skills

**Summary:** This query calculates the rounded average yearly salary (`ROUND(AVG(salary_year_avg), 2)`) for each skill across remote Data Analyst postings with specified salaries, returning the top 25. Based on the saved query results in `4_top_paying_skills.sql`, three clear trends stand out:

* **Big Data & Machine Learning:** Specialized tools like **PySpark (\$208,172.25)**, **DataRobot (\$155,485.50)**, **Pandas (\$151,821.33)**, **NumPy (\$143,512.50)**, **Databricks (\$141,906.60)**, and **Scikit-learn (\$125,781.25)** command top compensation.
* **Software Development & Deployment:** DevOps and workflow tools such as **Bitbucket (\$189,154.50)**, **GitLab (\$154,500.00)**, **Kubernetes (\$132,500.00)**, **Airflow (\$126,103.00)**, and **Jenkins (\$125,436.33)** reflect strong pay for analysts who understand automation and engineering pipelines.
* **Cloud & Data Engineering:** Infrastructure and database skills including **Couchbase (\$160,515.00)**, **Elasticsearch (\$145,000.00)**, **Linux (\$136,507.50)**, **PostgreSQL (\$123,878.75)**, and **GCP (\$122,500.00)** are strongly rewarded in high-paying remote roles.

```sql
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
LIMIT 25;
```

### 5. Optimal Skills

**Summary:** This script answers the question in two ways: first using two CTEs (`skills_demand` and `average_salary`) joined on `skill_id`, and then refactoring the same logic into a single, more concise query using `GROUP BY` and `HAVING COUNT(skills_job_dim.job_id) > 10`. Filtering out low-frequency outliers (`demand_count > 10`) ensures the final top 25 list highlights skills that offer both strong job security and competitive compensation.

```sql
WITH skills_demand AS (
    SELECT
        skills_dim.skill_id,
        skills_dim.skills,
        COUNT(skills_job_dim.job_id) AS demand_count
    FROM job_postings_fact
    INNER JOIN skills_job_dim
        ON job_postings_fact.job_id = skills_job_dim.job_id
    INNER JOIN skills_dim
        ON skills_job_dim.skill_id = skills_dim.skill_id
    WHERE
        job_title_short = 'Data Analyst'
        AND salary_year_avg IS NOT NULL
        AND job_work_from_home = TRUE
    GROUP BY
        skills_dim.skill_id,
        skills_dim.skills
),
average_salary AS (
    SELECT
        skills_dim.skill_id,
        skills_dim.skills,
        ROUND(AVG(salary_year_avg), 2) AS average_salary
    FROM job_postings_fact
    INNER JOIN skills_job_dim
        ON job_postings_fact.job_id = skills_job_dim.job_id
    INNER JOIN skills_dim
        ON skills_job_dim.skill_id = skills_dim.skill_id
    WHERE
        job_title_short = 'Data Analyst'
        AND salary_year_avg IS NOT NULL
        AND job_work_from_home = TRUE
    GROUP BY
        skills_dim.skill_id,
        skills_dim.skills
)
SELECT
    skills_demand.skill_id,
    skills_demand.skills,
    skills_demand.demand_count,
    average_salary.average_salary
FROM skills_demand
INNER JOIN average_salary
    ON skills_demand.skill_id = average_salary.skill_id
WHERE
    demand_count > 10
ORDER BY
    Average_salary DESC,
    demand_count DESC
LIMIT 25;

```

## 5. What I Learned

* **Database Setup & Indexing:** Defining primary keys, composite primary keys, foreign key relationships, table ownership, and performance indexes (`idx_company_id`, `idx_skill_id`, `idx_job_id`) in `2_create_tables.sql`, and bulk-loading CSVs with `COPY` in `3_modify_tables.sql`.
* **Complex JOINs:** Combining fact and dimension tables using `LEFT JOIN` (to preserve job postings when attaching company names) and chained `INNER JOIN` operations across the `skills_job_dim` bridge table.
* **Common Table Expressions (CTEs):** Structuring multi-step logic cleanly with `WITH` blocks (`top_paying_jobs`, `skills_demand`, `average_salary`) to make queries easier to read, debug, and maintain.
* **Aggregations & Rounding:** Summarizing skill frequency and compensation with `COUNT()`, `AVG()`, and `ROUND()`.
* **Grouping & Filtering:** Applying `WHERE` filters for remote work, job titles, and non-null salaries, grouping results with `GROUP BY`, and filtering aggregated counts with `HAVING`.
* **Sorting & Limiting:** Ranking top results using multi-column `ORDER BY` clauses and `LIMIT`.
* **Query Refactoring:** Rewriting the multi-CTE optimal skills query into a shorter, single-pass `GROUP BY` + `HAVING` query producing the same analytical view.

## 6. Conclusions

* **Core Stack Drives Top Roles:** Across the top-paying remote Data Analyst jobs analyzed, **SQL**, **Python**, and **Tableau** consistently form the foundation, frequently paired with **R**, **Snowflake**, **Pandas**, **Excel**, and **Power BI**.
* **Specialized Skills Push Salaries Higher:** The highest average salaries are linked to big data processing (**PySpark**, **Databricks**), machine learning (**DataRobot**, **Scikit-learn**), cloud/database platforms (**GCP**, **PostgreSQL**, **Couchbase**), and software/workflow tooling (**Bitbucket**, **GitLab**, **Kubernetes**, **Airflow**).
* **SQL Is Essential for Market Analysis:** Using PostgreSQL allowed structured, reproducible analysis of multi-table job posting data—turning tens of thousands of rows across four normalized CSV tables into clear salary and skill insights without manual spreadsheet bottlenecks.
* **Takeaways for Aspiring Data Analysts:** Master **SQL** first, pair it with **Python** and a BI tool like **Tableau** or **Power BI**, and gradually layer in cloud, big data, or engineering workflow skills to stay competitive for higher-paying remote opportunities.
