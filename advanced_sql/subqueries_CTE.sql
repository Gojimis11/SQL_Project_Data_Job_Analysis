/*
SELECT *
FROM ( -- SubQuery starts here
    SELECT *
    FROM job_postings_fact
    WHERE EXTRACT(MONTH FROM job_posted_date) = 1
) AS january_jobs;
-- SubQuery ends here */

WITH january_jobs AS ( -- CTE definition starts here
        SELECT *
        FROM job_postings_fact
        WHERE EXTRACT(MONTH FROM job_posted_date) = 1
) -- CTE definition ends here

SELECT *
FROM january_jobs;

SELECT name AS company_name
FROM company_dim
WHERE company_id IN (
    SELECT
        company_id
    FROM
        job_postings_fact
    WHERE
        job_no_degree_mention = true
    ORDER BY
        company_id
)

/*
 Find the companies that have the most job openings.
 -Get the total number of job postings per company id (job_posting_fact)
 -Return the total number of jobs with the company name (company_dim)
*/

WITH company_job_count AS (
    SELECT
        company_id,
        COUNT(*) AS total_jobs
    FROM
        job_postings_fact
    GROUP BY
        company_id
)

SELECT 
    company_dim.name AS company_name,
    company_job_count.total_jobs
FROM 
    company_dim
LEFT JOIN company_job_count ON company_job_count.company_id = company_dim.company_id
ORDER BY
    total_jobs DESC


-- Practice Problem 1
WITH top_5_skills AS (
    SELECT
        skill_id,
        COUNT(skill_id) AS top_skills
    FROM
        skills_job_dim
    GROUP BY
        skill_id
)

SELECT
    skills_dim.skills AS skill,
    top_5_skills.top_skills
FROM
    skills_dim
LEFT JOIN top_5_skills ON top_5_skills.skill_id = skills_dim.skill_id
ORDER BY
        top_skills DESC
LIMIT 5
