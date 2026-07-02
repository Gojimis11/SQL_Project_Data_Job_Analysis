SELECT 
    company.name,
    job_posted_date,
    job_health_insurance
FROM
    job_postings_fact AS jobs
LEFT JOIN
    company_dim AS company ON jobs.company_id = company.company_id
WHERE
    job_health_insurance = TRUE
    AND EXTRACT(YEAR FROM job_posted_date) = 2023
    AND EXTRACT(QUARTER FROM job_posted_date) = 2
LIMIT 10;